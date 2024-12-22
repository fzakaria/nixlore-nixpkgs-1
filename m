From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix hostPlatform.canExecute buildPlatform
Date: Sun, 22 Dec 2024 14:59:56 +0000
Message-ID: <367175.rc1894960999@nixpkgs.nixlore.dev>
In-Reply-To: <367175.rc1894666995@nixpkgs.nixlore.dev>
References: <367175@nixpkgs.nixlore.dev> <367175.rc1894666995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367175#discussion_r1894960999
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

Right, that makes sense. I will extend the comment above to say "instead of bytecode, which was built for buildPlatform".

This makes it a tiny bit more understandable, at least for me.
