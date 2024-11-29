From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove dead patch causing failures on BSDs
Date: Fri, 29 Nov 2024 04:35:38 +0000
Message-ID: <360044.rc1862932040@nixpkgs.nixlore.dev>
In-Reply-To: <360044.patch.3f2884a2867e@nixpkgs.nixlore.dev>
References: <360044@nixpkgs.nixlore.dev> <360044.patch.3f2884a2867e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360044#discussion_r1862932040
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext/default.nix b/pkgs/development/libraries/gettext/default.nix
> @@ -19,16 +19,7 @@ stdenv.mkDerivation rec {
> [...]
> -    # resulted in a getcwd prototype to be added in when it isn't needed.
> -    # Clang does not like this unless the "overridable" attribute was appied.
> -    # Since we don't need to redeclare getcwd, we can just remove it.
> -    #
> -    # Issue: https://github.com/NixOS/nixpkgs/issues/348658
> -    # Fixed in https://github.com/autotools-mirror/gettext/commit/cb2c1486336462c8180f487221181ee798b0e73e
> -    # Remove in 0.22.5 upgrade.
> -    ++ lib.optional (stdenv.cc.isClang && !stdenv.targetPlatform.isDarwin) ./fix-getcwd-clang.patch;

the patch file can be removed as well.
