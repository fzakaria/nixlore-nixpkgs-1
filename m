From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: split outputs, better platform support, and general cleanup.
Date: Fri, 08 Nov 2024 02:08:49 +0000
Message-ID: <293962.rc1833605305@nixpkgs.nixlore.dev>
In-Reply-To: <293962.r2422543744@nixpkgs.nixlore.dev>
References: <293962@nixpkgs.nixlore.dev> <293962.r2422543744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293962#discussion_r1833605305
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -92,8 +105,7 @@ let
>      SUPPORT_PKG = retdec-support;
>    } // lib.optionalAttrs enableTests {
>      KEYSTONE = keystone;
> -    # nixpkgs googletest is used
> -    # GOOGLETEST = googletest;
> +    GOOGLETEST = gtest.src // { rev = ""; };  # empty rev bypasses dep version checking

This is just for `check-dep`, right? Since we control that I think it’d be nice to have a cleaner interface for this than using the empty string as sentinel.
