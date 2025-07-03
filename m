From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix native stdenv build on ppc64
Date: Thu, 03 Jul 2025 19:55:48 +0000
Message-ID: <421280.rc2183653415@nixpkgs.nixlore.dev>
In-Reply-To: <421280.rc2183176477@nixpkgs.nixlore.dev>
References: <421280@nixpkgs.nixlore.dev> <421280.rc2183176477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421280#discussion_r2183653415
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

I haven't reported anything yet, and I can't find anything about it on the ML. I'll try to dig into this abit to make a useful report.

FWIW, this didn't used to happen the last time I was working on ppc64 support circa 1y ago, so it seems like a recent-ish regression in (insert all the 2025 releases of GNU stuff here). And I can't find another distro that has those versions packaged on ppc64 and runs the tests.

I think the cause *might* be [`float: Update to mostly guarantee ISO C 23 compliance.`](https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commit;h=fda40b6102f6a7452143d9c5cb66000805ace3b2) given the touched files, but I really haven't checked anything further in that regard yet…
