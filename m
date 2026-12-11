From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] various: Improve meta.position accuracy
Date: Fri, 11 Dec 2026 13:39:55 +0000
Message-ID: <594068.rc4888466928@nixpkgs.nixlore.dev>
In-Reply-To: <594068.rc4727235678@nixpkgs.nixlore.dev>
References: <594068@nixpkgs.nixlore.dev> <594068.rc4727235678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594068#discussion_r4888466928
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211133955.XPH00B-cxowXxqnbboZvgFiuyPHq22yxeG8P40EoLRA@z>

> diff --git a/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix b/pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix
> @@ -281,6 +286,7 @@ let
>      runCommand name
>        {
>          __structuredAttrs = true;
> +        pos = builtins.unsafeGetAttrPos "shortdesc" args;

The package set is generate from outside package metadata and each of thos entries contains a `shortdesc` and the `buildTeXLivePackage` function isn't accessible outside the `let-in` scope it is defined in.
