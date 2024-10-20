From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sysbox: init at 0.6.2
Date: Sun, 20 Oct 2024 01:33:45 +0000
Message-ID: <273241.c2424384735@nixpkgs.nixlore.dev>
In-Reply-To: <273241@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241#issuecomment-2424384735
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried doing a source build and got stuck. The sysbox build setup is...a bit tricky (to say the least) to work with. Here's the `pkgs/by-name/sy/sysbox/package.nix` I stopped at if someone else wants to try.

```nix
{
  lib,
  cacert,
  fetchFromGitHub,
  git,
  go,
  nix-update-script,
  protobuf,
  protoc-gen-go,
  protoc-gen-go-grpc,
  stdenv,
  versionCheckHook,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "sysbox";
  version = "0.6.4";

  src = fetchFromGitHub {
    owner = "nestybox";
    repo = "sysbox";
    rev = "refs/tags/v${finalAttrs.version}";
    fetchSubmodules = true;
    hash = "sha256-X2pBPfj3mPlp9ewbiQXoeT5ICv6bIrzMhGbhmUBgLd8=";
  };

  nativeBuildInputs = [
    # From buildGoModule.
    #
    # We don't use buildGoModule since the sysbox repository uses Git submodules with relative paths and nested builds (i.e. not a simple build).
    #
    # https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix
    cacert
    git
    go
    # Protocol Buffers for sysbox-ipc.
    protobuf
    protoc-gen-go
    protoc-gen-go-grpc
  ];

  # From buildGoModule.
  inherit (go) GOOS GOARCH;

  # The various Makefiles use some programs (e.g. hostname, ip) and FHS files (e.g. /etc/os-release) to set variables used by a few Make targets.
  #
  # Most of these targets are for tests instead of builds. We won't set them and will just eat some ugly warning messages instead.
  postPatch = ''
    # sysbox-ipc expects people to manually download the Protocol Buffer compiler, extract it to /usr/bin, and extract its included header files to /usr/local/include.
    #
    # See:
    # * https://github.com/nestybox/sysbox-ipc/blob/f05151f4b4c1df63d7fd241577ca032905c1bd0e/sysboxFsGrpc/sysboxFsProtobuf/Makefile
    # * https://github.com/nestybox/sysbox-ipc/blob/f05151f4b4c1df63d7fd241577ca032905c1bd0e/sysboxMgrGrpc/sysboxMgrProtobuf/Makefile
    substituteInPlace sysbox-ipc/sysboxFsGrpc/sysboxFsProtobuf/Makefile \
      --replace-warn "/usr/local/include" "${protobuf}/include"
    substituteInPlace sysbox-ipc/sysboxMgrGrpc/sysboxMgrProtobuf/Makefile \
      --replace-warn "/usr/local/include" "${protobuf}/include"

    # sysbox-ipc uses an old protoc-gen-go version that used to support Go gRPC code generation. This was removed after the release of protoc-gen-go-grpc.
    #
    # See: https://github.com/golang/protobuf/issues/1070
    substituteInPlace sysbox-ipc/sysboxFsGrpc/sysboxFsProtobuf/Makefile \
      --replace-warn "--go_out=plugins=grpc:." "--go_out=. --go-grpc_out=."
    substituteInPlace sysbox-ipc/sysboxMgrGrpc/sysboxMgrProtobuf/Makefile \
      --replace-warn "--go_out=plugins=grpc:." "--go_out=. --go-grpc_out=."
  '';

  # From buildGoModule.
  configurePhase = ''
    export GOCACHE=$TMPDIR/go-cache
    export GOPATH=$TMPDIR/go
    # ⛔ Go module lookup breaks in the build sandbox or due to GOPROXY=off. Not sure what to do.
    export GOPROXY=off
    export GOSUMDB=off
  '';

  buildFlags = [
    "sysbox-local"
    "HOSTNAME=nix"
  ];

  installFlags = [
    "install"
    "DESTDIR=${placeholder "out"}/bin"
  ];

  doInstallCheck = true;

  nativeInstallCheckInputs = [ versionCheckHook ];

  versionCheckProgramArg = "--version";

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
    description = "Open-source, next-generation \"runc\" that empowers rootless containers to run workloads such as Systemd, Docker, Kubernetes, just like VMs";
    homepage = "https://github.com/nestybox/sysbox";
    license = lib.licenses.asl20;
    mainProgram = "sysbox-runc";
    platforms = lib.platforms.linux;
    # TODO: Find maintainer(s).
    maintainers = with lib.maintainers; [ ];
  };
})
```

It would probably be doable with `buildGoModule` if sysbox switches to sourcing Go modules remotely instead of using submodules with relative file paths. That would likely mean publishing releases for each component repository separately at the expense of DX for them. Alternatively, they unify all modules into a single repository and Go module.

That might be their plan in the future but it's not clear if the justification to do that today is worth their workflow disruption before sysbox reaches 1.0.

---

As for this PR, we should probably also add the AArch64 Debian binary as well in addition to bumping up to 0.6.4.
