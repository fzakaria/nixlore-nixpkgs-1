From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: 13.0v -> 13.0w
Date: Sat, 28 Dec 2024 23:40:45 +0000
Message-ID: <367624.r2524863551@nixpkgs.nixlore.dev>
In-Reply-To: <367624@nixpkgs.nixlore.dev>
References: <367624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367624#pullrequestreview-2524863551
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you please:
- Remove the `with lib;` in the `meta` attrs
- Add
```nix
nativeInstallCheckInputs = [
  versionCheckHook
];
versionCheckProgramArg = [ "--version" ];
doInstallCheck = true;
```
after the `installPhase`.
- Add
```nix
passthru = {
  updateScript = nix-update-script { };
};
```
just above `meta`.
- Add
```nix
changelog = "https://github.com/zenorogue/hyperrogue/releases/tag/v${version}";
```
in `meta`
- Remove the "A " from `meta.description` (https://nixos.org/manual/nixpkgs/unstable/#var-meta-description)
- Re-order the `meta` attrs:
  - `description`
  - `homepage`
  - `changelog`
  - (the rest)
