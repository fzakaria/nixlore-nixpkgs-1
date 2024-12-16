From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: verify that we've installed the correct versions of OnlyOffice
Date: Mon, 16 Dec 2024 08:45:25 +0000
Message-ID: <365514.rc1886402121@nixpkgs.nixlore.dev>
In-Reply-To: <365514.rc1886334074@nixpkgs.nixlore.dev>
References: <365514@nixpkgs.nixlore.dev> <365514.rc1886334074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365514#discussion_r1886402121
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -121,7 +130,11 @@ buildNpmPackage {
>      mkdir -p "$out_cryptpad/www/common/onlyoffice/dist"
>      ${lib.concatMapStringsSep "\n" onlyoffice_install onlyoffice_versions}
>      ${x2t_install}
> -    rdfind -makehardlinks true -makeresultsfile false "$out_cryptpad/www/common/onlyoffice/dist"

Ah, good point. I've updated my patch to try to make this clearer: it's now called `--check` rather than `--check-only`, and I've added `--rdfind` and `--no-rdfind` options to make it obvious that we're doing a rdfind here. A side benefit of this is that if we somehow forgot to install `rdfind`, we'll fail to build, rather than silently stop running rdfind.
