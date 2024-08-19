From: "Kaisrlik" <Kaisrlik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 71.1 -> 79
Date: Mon, 19 Aug 2024 06:51:29 +0000
Message-ID: <322392.rc1721290217@nixpkgs.nixlore.dev>
In-Reply-To: <322392.rc1720009882@nixpkgs.nixlore.dev>
References: <322392@nixpkgs.nixlore.dev> <322392.rc1720009882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322392#discussion_r1721290217
X-GitHub-Login: Kaisrlik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libndctl/default.nix b/pkgs/development/libraries/libndctl/default.nix
> @@ -1,43 +1,65 @@
> [...]
>  
>    patchPhase = ''
>      patchShebangs test
>  
>      substituteInPlace git-version --replace /bin/bash ${stdenv.shell}
>      substituteInPlace git-version-gen --replace /bin/sh ${stdenv.shell}
> -
> -    echo "m4_define([GIT_VERSION], [${version}])" > version.m4;

Since project no longer uses m4 macros and build is completely switched to meson I though this is not necessary. 
On the other hand, they kept the logic if this m4 file exists they are taking version out of the file (if not they are using script to parse it out). Nevertheless the output is same.

I can keep original version in case it is preferred.
