From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailutils: 3.18 -> 3.19, clean up
Date: Sun, 15 Jun 2025 22:33:04 +0000
Message-ID: <416667.rc2148845312@nixpkgs.nixlore.dev>
In-Reply-To: <416667.rc2146923796@nixpkgs.nixlore.dev>
References: <416667@nixpkgs.nixlore.dev> <416667.rc2146923796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416667#discussion_r2148845312
X-GitHub-Login: SFrijters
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

Weird example to link that particular comment since that issue [was resolved some time ago and the code is no longer present](https://github.com/NixOS/nixpkgs/pull/217005/commits/699f1d0c762ba89af507617c88c4f01f340760df).

Regarding the tty stuff: looks like this was fixed in https://cgit.git.savannah.gnu.org/cgit/mailutils.git/commit/?id=016c4a978a69cc8990b5aab6c88cbac6fda57203 ("comsat/tests/testsuite.at: Use local file instead of the tty."). I'll add that to the commit message.

Regarding the LD_LIBRARY_PATH hack: I don't see how finding libraries could be that different for different systems if they are inside the sandbox? I'm building on a system without mailutils so it can't be leaking in from the system at any rate.
