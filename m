From: "Kaisrlik" <Kaisrlik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 71.1 -> 79
Date: Thu, 22 Aug 2024 12:04:38 +0000
Message-ID: <322392.rc1726927972@nixpkgs.nixlore.dev>
In-Reply-To: <322392.rc1720009882@nixpkgs.nixlore.dev>
References: <322392@nixpkgs.nixlore.dev> <322392.rc1720009882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322392#discussion_r1726927972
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

The version is already part of the file - https://github.com/pmem/ndctl/blob/16f45755f991f4fb6d76fec70a42992426c84234/git-version#L22 . In case we want to apply some suffix It wont be propagated to build, so let me revert it to original approach.
