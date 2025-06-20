From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: clean up
Date: Fri, 20 Jun 2025 17:40:19 +0000
Message-ID: <418218.rc2159436335@nixpkgs.nixlore.dev>
In-Reply-To: <418218.rc2159400786@nixpkgs.nixlore.dev>
References: <418218@nixpkgs.nixlore.dev> <418218.rc2159400786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418218#discussion_r2159436335
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
> @@ -9,47 +9,43 @@
> [...]
>      # tip at the time the update is performed.
>      rev = "207279d37dbefd555e1470cd1c5a840c469ca672";
>      hash = "sha256-oojADl5LaeO44+j4j/MpCs4c0Td4RwrBtqNB6ZEcELo=";
>    };
> -
>  in
>  stdenv.mkDerivation (finalAttrs: {
> -  srcs = [

What's the point of having `finalAttrs` if you then define everything in a `let`?
That's why I put the `src` inside `mkDerivation` and then this was the easiest way to deal with translations.
