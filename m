From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix native stdenv build on ppc64
Date: Sun, 06 Jul 2025 16:34:52 +0000
Message-ID: <421280.rc2188457548@nixpkgs.nixlore.dev>
In-Reply-To: <421280.rc2183176477@nixpkgs.nixlore.dev>
References: <421280@nixpkgs.nixlore.dev> <421280.rc2183176477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421280#discussion_r2188457548
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
> @@ -36,6 +36,11 @@ stdenv.mkDerivation {
>        ''
>          sed -i 's:gnulib-tests::g' Makefile.in
>        ''
> +    else if stdenv.hostPlatform.isPower64 then
> +      # x <= 1.0L assertion fails. Maybe an issue with long double behaviour - on POWER, IBM double-double implementation is used instead of an IEEE 754 compliant one.

Sent a mail to the ML, will add a link to it as a comment in the affected packages once it shows up in the mail archive.
