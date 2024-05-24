From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: add postInstallCheck
Date: Fri, 24 May 2024 12:36:48 +0000
Message-ID: <313979.rc1613412223@nixpkgs.nixlore.dev>
In-Reply-To: <313979.rc1611670591@nixpkgs.nixlore.dev>
References: <313979@nixpkgs.nixlore.dev> <313979.rc1611670591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313979#discussion_r1613412223
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/platformsh/package.nix b/pkgs/by-name/pl/platformsh/package.nix
> @@ -50,6 +50,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> +  doInstallCheck = true;
> +
> +  postInstallCheck = ''
> +    stat "''${!outputBin}/bin/${finalAttrs.meta.mainProgram}"

right it should fail with

```
install: cannot stat 'platformsh': No such file or directory
error: builder for '/nix/store/6rf9x6pxbmr9lwfxr71i9jdr65dzr262-platformsh-5.0.13.drv' failed with exit code 1
```
