From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_bintools-wrapper:_fix_late=E2=80=90bound_comman?= =?utf-8?q?d_references?=
Date: Sat, 26 Oct 2024 22:24:48 +0000
Message-ID: <351531.rc1817942477@nixpkgs.nixlore.dev>
In-Reply-To: <351531.rc1817933126@nixpkgs.nixlore.dev>
References: <351531@nixpkgs.nixlore.dev> <351531.rc1817933126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351531#discussion_r1817942477
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
> @@ -131,8 +131,8 @@ in stdenv.mkDerivation {
>        ASAN_OPTIONS=use_sigaltstack=0 ${emulator} ./sanitizers
>      ''}
>  
> -    echo "Check whether CC with NIX_CC_USE_RESPONSE_FILE hardcodes all required binaries..." >&2
> -    NIX_CC_USE_RESPONSE_FILE=1 ${CC} -v
> +    echo "Check whether CC and LD with NIX_X_USE_RESPONSE_FILE hardcodes all required binaries..." >&2
> +    NIX_CC_USE_RESPONSE_FILE=1 NIX_LD_USE_RESPONSE_FILE=1 ${CC} -v

> SGTM. I’m currently bootstrapping another `stdenv` so I won’t be able to test this myself tonight. What I’m curious about is why it only broken on Darwin before.

Because darwin has `use_response_file_by_default` and the cc-wrapper test is now run without anything in the path.
