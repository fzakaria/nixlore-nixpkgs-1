From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dpkg: 1.22.11 -> 1.22.19
Date: Wed, 04 Jun 2025 12:24:33 +0000
Message-ID: <370245.rc2126471012@nixpkgs.nixlore.dev>
In-Reply-To: <370245.rc2123787456@nixpkgs.nixlore.dev>
References: <370245@nixpkgs.nixlore.dev> <370245.rc2123787456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370245#discussion_r2126471012
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dpkg/package.nix b/pkgs/by-name/dp/dpkg/package.nix
> @@ -19,12 +19,12 @@
> [...]
> -  version = "1.22.11";
> +  version = "1.22.19";
>  
>    src = fetchgit {
>      url = "https://git.launchpad.net/ubuntu/+source/dpkg";
>      rev = "applied/${version}";
> -    hash = "sha256-mKyS0lPTG3ROcw8AhB4IdjNjvZK2YTGV9pbpjz/OLAc=";
> +    hash = "sha256-lSuq5VqBj5yKusZaT50sOf82/wd2FeS4g2ILaZT0HPM=";

The reason being there is two files called dpkg_buildtree.

❯  ls Dev-Environment/test/x34svjr2pbj1snqb3iwf4n12lcnnjila-source/scripts/t/ | grep -i Dpkg_BuildTree.t
Dpkg_BuildTree.t
dpkg_buildtree.t
```

Since on darwin file names are not case sensitive, this produces different hash.

```
❯  diff m5q15mb7cwm2g2l71x07avbjv17g4mw5-source x34svjr2pbj1snqb3iwf4n12lcnnjila-source -r -a
Only in x34svjr2pbj1snqb3iwf4n12lcnnjila-source/scripts/t: Dpkg_BuildTree.t
```

Debian devs are making this harder for no reason at all :(.
