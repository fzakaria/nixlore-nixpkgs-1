From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citations: 0.5.2 -> 0.6.2 fix build
Date: Thu, 04 Jan 2024 23:16:38 +0000
Message-ID: <272225.rc1442352308@nixpkgs.nixlore.dev>
In-Reply-To: <272225.rc1442348463@nixpkgs.nixlore.dev>
References: <272225@nixpkgs.nixlore.dev> <272225.rc1442348463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272225#discussion_r1442352308
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/citations/default.nix b/pkgs/applications/misc/citations/default.nix
> @@ -62,6 +60,13 @@ stdenv.mkDerivation (finalAttrs: {
>      darwin.apple_sdk.frameworks.Foundation
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang (lib.concatStringsSep " " [

This looks good enough to me. Probably @reckenrode can suggest a better fix.
