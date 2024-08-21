From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] hwinfo: several improvements
Date: Wed, 21 Aug 2024 07:32:05 +0000
Message-ID: <335909.rc1724559770@nixpkgs.nixlore.dev>
In-Reply-To: <335909.patch.5e5aa9d27464@nixpkgs.nixlore.dev>
References: <335909@nixpkgs.nixlore.dev> <335909.patch.5e5aa9d27464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335909#discussion_r1724559770
X-GitHub-Login: bjornfor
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

How does this work? It looks like an unfinished if-block?
