From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slushload: init at 3
Date: Sat, 26 Jul 2025 15:43:25 +0000
Message-ID: <425229.rc2233050935@nixpkgs.nixlore.dev>
In-Reply-To: <425229.patch.4261815f5c68@nixpkgs.nixlore.dev>
References: <425229@nixpkgs.nixlore.dev> <425229.patch.4261815f5c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425229#discussion_r2233050935
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slushload/package.nix b/pkgs/by-name/sl/slushload/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  wineWowPackages,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "slushload";
> +  version = "3";
> +
> +  src = fetchzip {
> +    url = "https://csdb.dk/getinternalfile.php/222989/slushload_v3.zip";

```suggestion
    url = "https://csdb.dk/getinternalfile.php/222989/slushload_v${finalAttrs.version}.zip";
```
