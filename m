From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hurl: fix build with libxml-2.14
Date: Sun, 22 Jun 2025 05:08:43 +0000
Message-ID: <418842.rc2160223836@nixpkgs.nixlore.dev>
In-Reply-To: <418842.patch.6da24ccc7e88@nixpkgs.nixlore.dev>
References: <418842@nixpkgs.nixlore.dev> <418842.patch.6da24ccc7e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418842#discussion_r2160223836
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hurl/package.nix b/pkgs/by-name/hu/hurl/package.nix
> @@ -24,6 +25,16 @@ rustPlatform.buildRustPackage rec {
>    useFetchCargoVendor = true;
>    cargoHash = "sha256-WyNActmsHpr5fgN1a3X9ApEACWFVJMVoi4fBvKhGgZ0=";
>  
> +  patches = [
> +    # Fix build with libxml-2.14, remove after next hurl release
> +    # https://github.com/Orange-OpenSource/hurl/pull/3977
> +    (fetchpatch {

Use fetchpatch2 with ?full_index=1.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
