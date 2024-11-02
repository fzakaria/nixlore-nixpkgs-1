From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nesting: init at 0.3.0
Date: Sat, 02 Nov 2024 01:30:08 +0000
Message-ID: <338281.c2452786390@nixpkgs.nixlore.dev>
In-Reply-To: <338281@nixpkgs.nixlore.dev>
References: <338281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338281#issuecomment-2452786390
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`apple-sdk` refactor is now in master. Local build with the latest unreleased `nesting` commit works now.

`pkgs/by-name/ne/nesting/package.nix`

```nix
{
  lib,
  # Need macOS 15+ for nested virtualization.
  apple-sdk_15,
  buildGoModule,
  fetchFromGitLab,
  nix-update-script,
  stdenv,
  versionCheckHook,
}:

buildGoModule rec {
  pname = "nesting";
  version = "0.2.2-dev";

  src = fetchFromGitLab {
    owner = "gitlab-org/fleeting";
    repo = "nesting";
    rev = "72e7d53e8567d950e4d29fd1f2e94507e92b482e";
    hash = "sha256-p9al3N5DdNC/e/DF5M9RgJgYOnNfHTyt47vP2rTe7I8=";
  };

  vendorHash = "sha256-3c2qemiBwiXTHIu52YOr9yAZLDQuhdthvvhMgfK7EZc=";

  subPackages = [ "cmd/nesting" ];

  # See https://gitlab.com/gitlab-org/fleeting/nesting/-/blob/v0.2.1/Makefile?ref_type=tags#L22-24.
  #
  # Needed for "nesting version" to not show "dev".
  ldflags =
    let
      # See https://gitlab.com/gitlab-org/fleeting/nesting/-/blob/v0.2.1/Makefile?ref_type=tags#L18.
      #
      # Couldn't find a way to substitute "go list ." into "ldflags".
      ldflagsPackageVariablePrefix = "gitlab.com/gitlab-org/fleeting/nesting";
    in
    [
      "-X ${ldflagsPackageVariablePrefix}.NAME=nesting"
      "-X ${ldflagsPackageVariablePrefix}.VERSION=v${version}"
      "-X ${ldflagsPackageVariablePrefix}.REVISION=${src.rev}"
    ];

  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_15 ];

  doInstallCheck = true;

  nativeInstallCheckInputs = [ versionCheckHook ];

  versionCheckProgram = "${builtins.placeholder "out"}/bin/${meta.mainProgram}";

  versionCheckProgramArg = "version";

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
    description = "Basic and opinionated daemon that sits in front of virtualization platforms";
    homepage = "https://gitlab.com/gitlab-org/fleeting/nesting";
    license = lib.licenses.mit;
    mainProgram = "nesting";
    # TODO: Find maintainer(s).
    maintainers = with lib.maintainers; [ ];
  };
}
```

`nix-build -A nesting`

```
# On aarch64-darwin.
...
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 0.2.2-dev in the output of the command /nix/store/3l0jj8kxaqfq9ma69fzmcz7mc29lz5nb-nesting-0.2.2-dev/bin/nesting version
Name:         nesting
Version:      v0.2.2-dev
Git revision: 72e7d53e8567d950e4d29fd1f2e94507e92b482e
Git ref:      HEAD
GO version:   go1.23.2
Built:        now
OS/Arch:      darwin/arm64
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
/nix/store/3l0jj8kxaqfq9ma69fzmcz7mc29lz5nb-nesting-0.2.2-dev
```

The minimum required Apple SDK version isn't documented for `nesting`, but Tart (the hypervisor used for GitLab Runners on macOS nested VMs) requests at least 15.0.

https://github.com/cirruslabs/tart/blob/3fb8069edd2fcd4e881d42000e3de1188af8d695/CONTRIBUTING.md

Granted, that doesn't really have any bearing on `nesting` since `nesting` communicates with Tart over a Unix socket.

Code-Hex/vz (used by `nesting`) requires at least 11.0 and supports up to 15.0+.

https://github.com/Code-Hex/vz/tree/8aa9759a535a4648035a5dba5cee844ba1dfcaa0

At least 15.0 is required for nested virtualization though.

https://github.com/Code-Hex/vz/commit/900e8e6eefa06d761bf258a10fbf090987145c54

This is because nested virtualization was introduced in macOS 15.

---

Need to ask upstream to bump `go.mod` versions again and publish a new release.
