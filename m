From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdlog: init at 1.10.0
Date: Sun, 18 May 2025 09:29:45 +0000
Message-ID: <408290.c2888883718@nixpkgs.nixlore.dev>
In-Reply-To: <408290@nixpkgs.nixlore.dev>
References: <408290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408290#issuecomment-2888883718
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol 
Because I not able to find any prior art (so I'm the first user?) maybe you are able to help out?
I'm not sure If I understood well how https://github.com/NixOS/nixpkgs/pull/403971 is supposed to work?

adding: 
```
env.HOME="1";
versionCheckDontIgnoreEnvironment = true | false; 
```

dev-tree: in sync with master from 2 hours ago
build-os: unstable-small (25.11.20250517.6315e9c)

... ends up in not having a HOME env var @ versionCheck time, so check fails.
Nerdlog does NOT need an actual home dir (eg. writableTmpDirAsHomeHook),
just setting HOME="1" is enough to pass the config check.

---

adding full code as reference: package.nix
```
{
  lib,
  buildGoModule,
  fetchFromGitHub,
  nix-update-script,
  versionCheckHook,
}:
buildGoModule (finalAttrs: {
  pname = "nerdlog";
  version = "1.7.2";

  src = fetchFromGitHub {
    owner = "dimonomid";
    repo = "${finalAttrs.pname}";
    tag = "v${finalAttrs.version}";
    hash = "sha256-5duKO5Ep++M+I8TXhtFpWydikzMC1AQefzFQEQjbeq4=";
  };

  env = {
    CGO_ENABLED = 0;
    HOME = "1"; # workaround upstream bug, needed for versionCheckHook
  };
  subPackages = ["cmd/nerdlog"];

  ldflags = [
    "-s"
    "-w"
    "-X github.com/dimonomid/nerdlog/version.version=${finalAttrs.version}"
    "-X github.com/dimonomid/nerdlog/version.commit=${finalAttrs.src.rev}"
    "-X github.com/dimonomid/nerdlog/version.date=1970-01-01T00:00:00Z"
    "-X github.com/dimonomid/nerdlog/version.builtBy=nix@nixpkgs"
  ];

  vendorHash = "sha256-J3u8MXUXoMttj4dVKAcuMvqCOsbYzHnulunXxprV8hA=";

  passthru.updateScript = nix-update-script {};

  doInstallCheck = true;
  versionCheckDontIgnoreEnvironment = true;
  nativeInstallCheckInputs = [versionCheckHook];
  versionCheckProgram = "${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}";
  versionCheckProgramArg = "--version";

    meta = {
    changelog = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.owner}/releases/tag/v${finalAttrs.version}";
    homepage = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.owner}";
    description = "Fast, remote-first, multi-host TUI log viewer with timeline histogram and no central server";
    license = lib.licenses.mit;
    mainProgram = "${finalAttrs.pname}";
    maintainers = with lib.maintainers; [paepcke];
  };
})
```
