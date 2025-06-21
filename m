From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailutils: 3.18 -> 3.19, clean up
Date: Sat, 21 Jun 2025 10:31:05 +0000
Message-ID: <416667.rc2160000933@nixpkgs.nixlore.dev>
In-Reply-To: <416667.rc2146923796@nixpkgs.nixlore.dev>
References: <416667@nixpkgs.nixlore.dev> <416667.rc2146923796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416667#discussion_r2160000933
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
> @@ -108,23 +112,10 @@ stdenv.mkDerivation rec {
> [...]
> -    sed -i '/AT_TESTED/d' libmu_scm/tests/testsuite.at
> -    # Provide libraries for mhn.
> -    export LD_LIBRARY_PATH=$(pwd)/lib/.libs
> -  '';
>  
> -  postCheck = ''
> -    unset LD_LIBRARY_PATH
> -  '';

> Weird example to link that particular comment since that issue [was resolved some time ago and the code is no longer present](https://github.com/NixOS/nixpkgs/pull/217005/commits/699f1d0c762ba89af507617c88c4f01f340760df).

Ah, then that's my mistake.
