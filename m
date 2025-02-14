From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zoom-us: fix memory usage bug, add test, update
Date: Fri, 14 Feb 2025 17:39:00 +0000
Message-ID: <381281.rc1956511189@nixpkgs.nixlore.dev>
In-Reply-To: <381281.patch.4357610c85cc@nixpkgs.nixlore.dev>
References: <381281@nixpkgs.nixlore.dev> <381281.patch.4357610c85cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381281#discussion_r1956511189
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -220,6 +228,7 @@ stdenv.mkDerivation {
>    dontPatchELF = true;
>  
>    passthru.updateScript = ./update.sh;
> +  passthru.tests.startwindow = callPackage ./test.nix { };

Future PR: this should do something like this, so that it tests the derivation that it's attached to in the presence of overrides.

```suggestion
  passthru.tests.startwindow = callPackage ./test.nix {
    zoom-us = finalAttrs.finalPackage;
  };
```
