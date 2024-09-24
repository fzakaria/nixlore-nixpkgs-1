From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] perl540: fix build in stage1, add C locale patch
Date: Tue, 24 Sep 2024 16:03:31 +0000
Message-ID: <343761.rc1773646056@nixpkgs.nixlore.dev>
In-Reply-To: <343761.rc1773525693@nixpkgs.nixlore.dev>
References: <343761@nixpkgs.nixlore.dev> <343761.rc1773525693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343761#discussion_r1773646056
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
> @@ -67,6 +67,9 @@ stdenv.mkDerivation (rec {
>      ++ lib.optional ((lib.versions.majorMinor version) == "5.38") ./no-sys-dirs-5.38.0.patch
>      ++ lib.optional ((lib.versions.majorMinor version) == "5.40") ./no-sys-dirs-5.40.0.patch
>  
> +    # Fix compilation on platforms with only a C locale: https://github.com/Perl/perl5/pull/22569
> +    ++ lib.optional (version == "5.40.0") ./fix-build-with-only-C-locale-5.40.0.patch

I sometimes wonder why Nix's [`builtin:fetchurl`](https://github.com/NixOS/nix/blob/master/src/libexpr/fetchurl.nix#L19) isn't used in situations like this.
