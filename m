From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libwacom{,-surface}: move tests to passthru, move to by-name, nixfmt, update all to 2.12.2
Date: Mon, 12 Aug 2024 20:48:51 +0000
Message-ID: <334218.rc1714352339@nixpkgs.nixlore.dev>
In-Reply-To: <334218.rc1714316336@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev> <334218.rc1714316336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218#discussion_r1714352339
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libwacom/package.nix b/pkgs/by-name/li/libwacom/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  doCheck = false;
> +  mesonFlags = [
> +    testsDisabled
> +    "--sysconfdir=/etc"
> +  ];
> +
> +  passthru = {
> +    tests = finalAttrs.finalPackage.overrideAttrs (prevAttrs: {

> I do not see how defining functions for modifying flags and applying them optionally while requiring invasion on implementation details is simpler than defining the flags in terms of the optional value.

Oh, I'm agreeing with you. Simple in this case should be read as "able to be typed out without thinking too hard about it because I know I'll get feedback" not "actually simple". 😬
