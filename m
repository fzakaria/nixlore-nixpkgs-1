From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] hwinfo: several improvements
Date: Wed, 21 Aug 2024 07:49:05 +0000
Message-ID: <335909.rc1724587925@nixpkgs.nixlore.dev>
In-Reply-To: <335909.rc1724559770@nixpkgs.nixlore.dev>
References: <335909@nixpkgs.nixlore.dev> <335909.rc1724559770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335909#discussion_r1724587925
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
> @@ -63,6 +59,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    passthru.tests = {
>      version = testers.testVersion { package = finalAttrs.finalPackage; };
> +    no-usr = testers.testEqualContents {
> +      assertion = "There should be no /usr/ paths in the binaries";
> +      # There is a bash script that refers to lshal, which is deprecated and not available in Nixpkgs.
> +      # We'll allow this line, but nothing else.
> +      expected = writeText "expected" ''
> +        if [ -x /usr/bin/lshal ] ; then

Indeed, this is the only allowed line in the output. Since hwinfo has several references to `/` in its codebase it seemed like a good approach to look at the actual derivation result.
