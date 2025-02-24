From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcdio: 2.1.0 -> 2.2.0
Date: Mon, 24 Feb 2025 10:46:56 +0000
Message-ID: <384619.rc1967395867@nixpkgs.nixlore.dev>
In-Reply-To: <384619.patch.b8d7e46ef32c@nixpkgs.nixlore.dev>
References: <384619@nixpkgs.nixlore.dev> <384619.patch.b8d7e46ef32c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384619#discussion_r1967395867
X-GitHub-Login: jopejoe1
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

Any reason for not using `fetchFromGitHub` and adding `autoreconfHook` to `nativeBuildInputs`?
