From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nautilus: Add NixOS module and pass extensions thru wrapper
Date: Thu, 13 Jun 2024 14:27:24 +0000
Message-ID: <319535.rc1638319916@nixpkgs.nixlore.dev>
In-Reply-To: <319535.rc1638055099@nixpkgs.nixlore.dev>
References: <319535@nixpkgs.nixlore.dev> <319535.rc1638055099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319535#discussion_r1638319916
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
> @@ -35,105 +37,121 @@
> [...]
> +    inherit
> +      makeWrapper
> +      symlinkJoin
> +      nautilusExtensions
> +      lib
> +      ;
> +    nautilus = unwrapped;
> +  }

> I can imagine having something like `makeExtensionWrapper { varName = "NAUTILUS_4_EXTENSION_DIR"; extensionPath = "lib/…"; package = unwrapped; plugins = nautilusExtensions; }` that would scan the whole derivation but there are several design questions that I did not want to dig into now. We can introduce such helper function later.
> 
> I did not want to have two different attributes since that is confusing for some users (based on questions I have seen), see also the commit message.

Fair enough. Especially when the attribute eventually evaluates to the unwrapped derivation if there are no extensions enabled.
