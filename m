From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kstars: 3.6.9 -> 3.7.0 + fixing build failure
Date: Wed, 03 Apr 2024 12:34:02 +0000
Message-ID: <301210.rc1549646426@nixpkgs.nixlore.dev>
In-Reply-To: <301210.rc1549618255@nixpkgs.nixlore.dev>
References: <301210@nixpkgs.nixlore.dev> <301210.rc1549618255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301210#discussion_r1549646426
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
> @@ -37,13 +37,11 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner = "KDE";
> -    repo = "kstars";
> -    rev = "stable-${finalAttrs.version}";
> -    hash = "sha256-28RRW+ncMiQcBb/lybEKTeV08ZkF3IqLkeTHNW5nhls=";
> +  src = fetchurl {
> +    url = "mirror://kde/stable/kstars/kstars-${finalAttrs.version}.tar.xz";
> +    sha256 = "sha256-yvN1k0LqUi5Odb34Nk8UP5qoIbFUcvUiyESpoMKmuqg=";

fixed
