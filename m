From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.NetSNMP: add patch to support modern SHA algorithms for authentication
Date: Mon, 21 Oct 2024 15:14:58 +0000
Message-ID: <349861.c2426979466@nixpkgs.nixlore.dev>
In-Reply-To: <349861@nixpkgs.nixlore.dev>
References: <349861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349861#issuecomment-2426979466
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi there!
>
> The patch seems fine to me, but there are some differences between the one vendored in here and the one from OpenBSD ports.
>
> Nothing bad I'm sure, but there are `} else {` and ` our $VERSION = v4.0.1;` removed in the OpenBSD one that is not removed in this patch.
>
> ```
> Index: lib/Net/SNMP/Security/USM.pm			      |	diff --git a/lib/Net/SNMP/Security/USM.pm b/lib/Net/SNMP/Secu
> --- lib/Net/SNMP/Security/USM.pm.orig			      |	index 4fb5742..da82212 100644
> +++ lib/Net/SNMP/Security/USM.pm			      |	--- a/lib/Net/SNMP/Security/USM.pm
> @@ -25,9 +25,10 @@ use Net::SNMP::Message qw(		      |	+++ b/lib/Net/SNMP/Security/USM.pm
> 							      >	@@ -25,8 +25,9 @@ use Net::SNMP::Message qw(
>  							      |	+
> +							      |	
>  our $VERSION = v4.0.1;					      <
>  							      |	+
> -   } else {						      <
>  							      |	+
> +							      |	
> +   } else {						      |	    } else {
> 							      >	-
> ```
>
> Generated with:
>
> ```shell
> curl -so /tmp/net-smtp-openbsd.patch https://raw.githubusercontent.com/openbsd/ports/ab6365da3ac861e1c56520acdf388d421b357c17/net/p5-Net-SNMP/patches/patch-lib_Net_SNMP_Security_USM_pm
> curl -so /tmp/net-smtp-nixpkgs-pr349861.patch https://raw.githubusercontent.com/NixOS/nixpkgs/fbcd0a2761e960a01eb6dde36a9a26259059c0f5/pkgs/development/perl-modules/net-snmp-enable-newer-sha-algorithms.patch
> diff --suppress-common-lines --color=always -y /tmp/net-smtp-openbsd.patch /tmp/net-smtp-nixpkgs-pr349861.patch
> ```
@stigtsp Thanks for finding that discrepancy. I must have screwed up the patch somehow when I imported it into Git or exported it from Git. I wish I could get `fetchpatch` to work for the patch, but it was giving me some trouble.
