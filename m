From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfprint*: update to 1.94.7
Date: Sun, 31 Mar 2024 23:24:59 +0000
Message-ID: <299624.rc1545863113@nixpkgs.nixlore.dev>
In-Reply-To: <299624.rc1545770089@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev> <299624.rc1545770089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624#discussion_r1545863113
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix b/pkgs/development/libraries/libfprint-2-tod1-goodix/default.nix
> @@ -25,6 +25,7 @@ stdenv.mkDerivation {
>    '';
>  
>    passthru.driverPath = "/lib/libfprint-2/tod-1";
> +  passthru.needsLibfprint_1_90 = true;  # https://gitlab.freedesktop.org/libfprint/libfprint/-/issues/484

Pushed. Given that `vfs0900` is both the only driver that didn't have this pinned, and is the only non-proprietary driver that we package, I'm less concerned about collecting bug reports for the rest. I'm not going to hold my breath for them to receive updates. And I suppose maintainers (or adventurous users) of the individual drivers may come along and check— I think that the attribute being visible in the module's `defaultText` will go some way towards piquing their interest/raising awareness.
