From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clazy: 1.12 -> 1.13
Date: Tue, 31 Dec 2024 14:27:53 +0000
Message-ID: <369681.rc1900138086@nixpkgs.nixlore.dev>
In-Reply-To: <369681.rc1900135465@nixpkgs.nixlore.dev>
References: <369681@nixpkgs.nixlore.dev> <369681.rc1900135465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369681#discussion_r1900138086
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/clazy/default.nix b/pkgs/development/tools/analysis/clazy/default.nix
> @@ -5,17 +5,19 @@
> [...]
> +  version = "1.13";
>  
>    src = fetchFromGitHub {
>      owner = "KDE";
>      repo = "clazy";
> -    rev = "v${version}";
> -    sha256 = "sha256-Fex0BAmCZUYcNJriHHt/QPi5IgSH/yhnpGCFFZMMD/g=";
> +    tag = finalAttrs.version;

No, it seems that they stopped prepending their tags with `v`.
At least, the tag for 1.13 is just `1.13`.
Maybe it's an error on their end, but until we know, we have to remove it.
