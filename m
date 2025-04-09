From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdg-desktop-portal-termfilechooser: 0.4.0 -> 1.0.5; add updateScript
Date: Wed, 09 Apr 2025 02:18:38 +0000
Message-ID: <397257.rc2034333900@nixpkgs.nixlore.dev>
In-Reply-To: <397257.patch.d5b843c74e78@nixpkgs.nixlore.dev>
References: <397257@nixpkgs.nixlore.dev> <397257.patch.d5b843c74e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397257#discussion_r2034333900
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -9,16 +9,17 @@
> [...]
> +  version = "1.0.5";
>  
>    src = fetchFromGitHub {
>      owner = "hunkyburrito";
>      repo = "xdg-desktop-portal-termfilechooser";
> -    rev = "c35af27e323a492cbb3b19bdd135657ae523caef";
> -    hash = "sha256-9bxhKkk5YFBhR2ylcDzlvt4ltYuF174w00EJK5r3aY0=";
> +    rev = "v${finalAttrs.version}";

nit, but since you're touching that line anyway...

```suggestion
    tag = "v${finalAttrs.version}";
```
