From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitSetupHook: init
Date: Sun, 27 Apr 2025 22:18:12 +0000
Message-ID: <402320.rc2062734447@nixpkgs.nixlore.dev>
In-Reply-To: <402320.patch.05401247c609@nixpkgs.nixlore.dev>
References: <402320@nixpkgs.nixlore.dev> <402320.patch.05401247c609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402320#discussion_r2062734447
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitSetupHook/package.nix b/pkgs/by-name/gi/gitSetupHook/package.nix
> @@ -0,0 +1,13 @@
> [...]
> +  makeSetupHook,
> +}:
> +
> +makeSetupHook {
> +  name = "gitSetupHook";
> +
> +  substitutions = {
> +    gitMinimal = "${gitMinimal}/bin/git";

```suggestion
    gitMinimal = lib.getExe gitMinimal;
```
nit
