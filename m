From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfprint*: update to 1.94.7
Date: Sun, 31 Mar 2024 22:46:22 +0000
Message-ID: <299624.rc1545858851@nixpkgs.nixlore.dev>
In-Reply-To: <299624.rc1545770089@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev> <299624.rc1545770089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624#discussion_r1545858851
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

Alright, let's do that! :) I'll add the attribute for all drivers other than `vfs0090`. I've not tested that one, but I am using [a fork of it](https://gitlab.com/bingch/libfprint-tod-vfs0090) and have pulled in a patch from that which makes it compile on v1.92.0+, so it seems relatively likely that it'll work.

Besides that, do you have any idea what the upgrade path for this will look like? How do we best get users to test if the latest version works? I'd like to pave the way to us either having a bug report link attached to each of the pins, or the pin removed if determined to not be necessary.
