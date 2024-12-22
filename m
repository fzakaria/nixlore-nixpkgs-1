From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: fix hostPlatform.canExecute buildPlatform
Date: Sun, 22 Dec 2024 14:52:47 +0000
Message-ID: <367175.rc1894958738@nixpkgs.nixlore.dev>
In-Reply-To: <367175.rc1894666995@nixpkgs.nixlore.dev>
References: <367175@nixpkgs.nixlore.dev> <367175.rc1894666995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367175#discussion_r1894958738
X-GitHub-Login: alyssais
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

I think what I did is correct.  It's been a long time, but what I guess happens here is that since luac can't cross compile, it always compiles code for the platform it's being run on, the build platform.  If the host platform can execute code for the build platform, then we can just install that compiled code and it's fine.  If it can't, we have to fall back to interpreting.
