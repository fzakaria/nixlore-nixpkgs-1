From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] av1an: 0.4.3 -> 0.4.4
Date: Fri, 17 Jan 2025 17:12:05 +0000
Message-ID: <370509.rc1920501307@nixpkgs.nixlore.dev>
In-Reply-To: <370509.patch.9546eca07967@nixpkgs.nixlore.dev>
References: <370509@nixpkgs.nixlore.dev> <370509.patch.9546eca07967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370509#discussion_r1920501307
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/av1an/package.nix b/pkgs/by-name/av/av1an/package.nix
> @@ -65,11 +68,10 @@ symlinkJoin {
> [...]
> -    #tests.version = testers.testVersion {
> -    #  package = av1an;
> -    #  inherit (av1an-unwrapped) version;
> -    #};
> +    tests.version = testers.testVersion {
> +      package = av1an;
> +      inherit (av1an-unwrapped) version;
> +    };

Please use `versionCheckHook` instead. It runs at build time:

```nix
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  versionCheckProgramArg = [ "--version" ];
  doInstallCheck = true;
```
