From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.keras: remove tf-keras dependency
Date: Wed, 02 Oct 2024 20:52:42 +0000
Message-ID: <345793.rc1785237589@nixpkgs.nixlore.dev>
In-Reply-To: <345793.rc1784556241@nixpkgs.nixlore.dev>
References: <345793@nixpkgs.nixlore.dev> <345793.rc1784556241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345793#discussion_r1785237589
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -19,16 +18,15 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "keras";
>    version = "3.5.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";
> -

> pypy is still on 3.9

What I meant is that the two versions that we officially support are currently 3.11 and 3.12.
Hence, I believe that removing those `disabled` statements when the supported version is lower than 3.10-11 does not impact too many people.

Anyway, I totally get the other side of the coin, preventing user triggering useless builds.
I think that in the end, the package maintainer should have the final say. As I am not the one for `tf-keras`, I can revert my change for this package if you want.
