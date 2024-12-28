From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ruby-grpc:_Only_apply_the_GCC_14_patch_if_it?= =?utf-8?q?=E2=80=99s_not_upstream?=
Date: Sat, 28 Dec 2024 07:12:33 +0000
Message-ID: <368732.rc1898854662@nixpkgs.nixlore.dev>
In-Reply-To: <368732.rc1898842434@nixpkgs.nixlore.dev>
References: <368732@nixpkgs.nixlore.dev> <368732.rc1898842434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368732#discussion_r1898854662
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -409,14 +409,14 @@ in
>      hardeningDisable = [ "format" ];
>      env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
>      patches = [
> -      (fetchpatch {
> +      (lib.optional (lib.versionOlder attrs.version "1.65.0") (fetchpatch {

No, it isn’t, but I don’t know which version cutoff to use for that one. BoringSSL was updated four times in the relevant range (v1.64.0-pre1\~41, v1.65.0-pre1\~90, v1.66.0-pre1\~18, v1.67.0-pre1\~7).
