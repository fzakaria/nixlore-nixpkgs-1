From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcdio: 2.1.0 -> 2.2.0
Date: Mon, 24 Feb 2025 16:32:21 +0000
Message-ID: <384619.rc1968005600@nixpkgs.nixlore.dev>
In-Reply-To: <384619.rc1967395867@nixpkgs.nixlore.dev>
References: <384619@nixpkgs.nixlore.dev> <384619.rc1967395867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384619#discussion_r1968005600
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcdio/default.nix b/pkgs/development/libraries/libcdio/default.nix
> @@ -14,29 +13,13 @@
> [...]
>    pname = "libcdio";
> -  version = "2.1.0";
> +  version = "2.2.0";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/libcdio/libcdio-${version}.tar.bz2";
> -    sha256 = "0avi6apv5ydjy6b9c3z9a46rvp5i57qyr09vr7x4nndxkmcfjl45";
> +    url = "https://github.com/libcdio/libcdio/releases/download/${version}/${pname}-${version}.tar.bz2";

I tried that first and it did not work. It modified some files that needed texinfo to rebuild, but even after adding that it was producing errors that I couldn't understand so I switched to the preconfigured release. It might be an autoconf or texinfo version issue.
