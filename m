From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_gcc:_gcc=5F13_=E2=86=92_gcc=5F14?=
Date: Tue, 10 Sep 2024 14:36:34 +0000
Message-ID: <340612.rc1752116359@nixpkgs.nixlore.dev>
In-Reply-To: <340612.patch.a4145a81d1fd@nixpkgs.nixlore.dev>
References: <340612@nixpkgs.nixlore.dev> <340612.patch.a4145a81d1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340612#discussion_r1752116359
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
> @@ -26,6 +26,10 @@ let
>      # required for cross compilation
>      makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
>  
> +    env = lib.optionalAttrs stdenv.cc.isGNU {
> +      NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
> +    };

As mentioned on Matrix by (I think) @emilazy, it would be great if there were tool assistance for notating parts of a derivation that should be attempted to be removed on next update.

@infinisil, maybe this is something that `nixpkgs-vet` could do in time... though upon further thought, it's closer to the job that ofBorg does.
