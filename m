From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix hostPlatform.canExecute buildPlatform
Date: Sat, 21 Dec 2024 18:15:39 +0000
Message-ID: <367175.rc1894666995@nixpkgs.nixlore.dev>
In-Reply-To: <367175.patch.0010ba25b80e@nixpkgs.nixlore.dev>
References: <367175@nixpkgs.nixlore.dev> <367175.patch.0010ba25b80e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367175#discussion_r1894666995
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
> @@ -253,7 +253,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # Upstream luac can't cross compile, so we have to install the lua sources
>      # instead of bytecode:
>      # https://www.lua.org/wshop13/Jericke.pdf#page=39
> -    + lib.optionalString (!stdenv.hostPlatform.canExecute stdenv.buildPlatform) ''
> +    + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''

This was introduced in #255074. I'm not sure whether my change is correct, because the same patch also added another canExecute check in "right" order - so maybe this was on purpose? I don't understand why, though.

@alyssais can you have a look?
