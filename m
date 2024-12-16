From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: verify that we've installed the correct versions of OnlyOffice
Date: Mon, 16 Dec 2024 07:58:26 +0000
Message-ID: <365514.rc1886334074@nixpkgs.nixlore.dev>
In-Reply-To: <365514.patch.ca965ec64f5c@nixpkgs.nixlore.dev>
References: <365514@nixpkgs.nixlore.dev> <365514.patch.ca965ec64f5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365514#discussion_r1886334074
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -121,7 +130,11 @@ buildNpmPackage {
>      mkdir -p "$out_cryptpad/www/common/onlyoffice/dist"
>      ${lib.concatMapStringsSep "\n" onlyoffice_install onlyoffice_versions}
>      ${x2t_install}
> -    rdfind -makehardlinks true -makeresultsfile false "$out_cryptpad/www/common/onlyoffice/dist"

(I'd argue that it is unexpected for --check-only to run rdfind, but it's not like this has any impact to the actual content so I'm fine with that)
