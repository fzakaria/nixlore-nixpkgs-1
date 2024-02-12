From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kstars: 3.6.7 -> 3.6.9
Date: Mon, 12 Feb 2024 10:54:14 +0000
Message-ID: <281099.rc1486018642@nixpkgs.nixlore.dev>
In-Reply-To: <281099.rc1485200945@nixpkgs.nixlore.dev>
References: <281099@nixpkgs.nixlore.dev> <281099.rc1485200945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281099#discussion_r1486018642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
> @@ -1,36 +1,86 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://kde/stable/kstars/kstars-${version}.tar.xz";
> -    sha256 = "sha256-uEgzvhlHHpXyvi3Djfwg3GmYeZq+r48m7OJFIDARpe4=";
> +  src = fetchFromGitHub {
> +    owner = "KDE";
> +    repo = "kstars";
> +    rev = "b384ced";

That's not a tag, but a branch. I am really confused why they are doing this.
We have a similar problem with branches as in when they push to it, the hash is wrong.
