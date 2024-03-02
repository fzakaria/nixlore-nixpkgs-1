From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_opencollada:_switch_from_`disable-warnings-if-g?= =?utf-8?q?cc13`_to_removing_`-We=E2=80=A6?=
Date: Sat, 02 Mar 2024 08:08:12 +0000
Message-ID: <292433.rc1509918044@nixpkgs.nixlore.dev>
In-Reply-To: <292433.patch.ef801a74bb3e@nixpkgs.nixlore.dev>
References: <292433@nixpkgs.nixlore.dev> <292433.patch.ef801a74bb3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292433#discussion_r1509918044
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencollada/default.nix b/pkgs/development/libraries/opencollada/default.nix
> @@ -27,7 +29,9 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ libxml2 pcre ];
> 
>    postPatch = ''
> -    patch -p1 < ${./pcre.patch}
> +    # Drop blanket -Werror as it tends to fail on newer toolchain for
> +    # minor warnings. In thsi case it was gcc-13 build failure.

Minor typo:
```suggestion
    # minor warnings. In this case it was gcc-13 build failure.
```
