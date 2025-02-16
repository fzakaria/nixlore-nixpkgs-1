From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: fix static
Date: Sun, 16 Feb 2025 20:38:13 +0000
Message-ID: <382627.rc1957409123@nixpkgs.nixlore.dev>
In-Reply-To: <382627.rc1957384331@nixpkgs.nixlore.dev>
References: <382627@nixpkgs.nixlore.dev> <382627.rc1957384331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382627#discussion_r1957409123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/ostree/package.nix b/pkgs/by-name/os/ostree/package.nix
> @@ -59,6 +60,13 @@ in stdenv.mkDerivation rec {
>      sha256 = "sha256-VOM4fe4f8WAxoGeayitg2pCrf0omwhGCIzPH8jAAq+4=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "static-pkg-config.patch";
> +      url = "https://github.com/ostreedev/ostree/pull/3382.patch";
> +      hash = "sha256-VCQLq4OqmojtB7WFHNNV82asgXPGq5tKoJun66eUntY=";

Since the PR is merged, we can do that
