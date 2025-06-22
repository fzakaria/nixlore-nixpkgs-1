From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hurl: fix build with libxml-2.14
Date: Sun, 22 Jun 2025 08:02:47 +0000
Message-ID: <418842.rc2160257290@nixpkgs.nixlore.dev>
In-Reply-To: <418842.patch.6da24ccc7e88@nixpkgs.nixlore.dev>
References: <418842@nixpkgs.nixlore.dev> <418842.patch.6da24ccc7e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418842#discussion_r2160257290
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hurl/package.nix b/pkgs/by-name/hu/hurl/package.nix
> @@ -24,6 +25,16 @@ rustPlatform.buildRustPackage rec {
> [...]
>    cargoHash = "sha256-WyNActmsHpr5fgN1a3X9ApEACWFVJMVoi4fBvKhGgZ0=";
>  
> +  patches = [
> +    # Fix build with libxml-2.14, remove after next hurl release
> +    # https://github.com/Orange-OpenSource/hurl/pull/3977
> +    (fetchpatch2 {
> +      name = "fix-libxml_2_14";
> +      url = "https://github.com/Orange-OpenSource/hurl/commit/7c7b410c3017aeab0dfc74a6144e4cb8e186a10a.patch??full_index=1";

```suggestion
      url = "https://github.com/Orange-OpenSource/hurl/commit/7c7b410c3017aeab0dfc74a6144e4cb8e186a10a.patch?full_index=1";
```
