From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailutils: 3.18 -> 3.19, clean up
Date: Sat, 14 Jun 2025 12:24:44 +0000
Message-ID: <416667.rc2146923316@nixpkgs.nixlore.dev>
In-Reply-To: <416667.patch.90da89f94f83@nixpkgs.nixlore.dev>
References: <416667@nixpkgs.nixlore.dev> <416667.patch.90da89f94f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416667#discussion_r2146923316
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
> @@ -30,17 +30,15 @@
> [...]
>    src = fetchurl {
> -    url = "mirror://gnu/${pname}/${pname}-${version}.tar.xz";
> +    url = "mirror://gnu/mailutils/mailutils-${finalAttrs.version}.tar.xz";
>      hash = "sha256-UCMNIANsW4rYyWsNmWF38fEz+6THx+O0YtOe6zCEn0U=";
>    };
>  
> -  separateDebugInfo = true;
> -

Why move this? Usually in my experience we put outputs (including separateDebugInfo) immediately after src.
