From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] cc-wrapper: expose a single, consistent libcxx
Date: Sat, 20 Jan 2024 22:40:07 +0000
Message-ID: <282221.rc1460685556@nixpkgs.nixlore.dev>
In-Reply-To: <282221.patch.c940f6ee60f7@nixpkgs.nixlore.dev>
References: <282221@nixpkgs.nixlore.dev> <282221.patch.c940f6ee60f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282221#discussion_r1460685556
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -55,6 +55,26 @@
>  , includeFortifyHeaders ? null
>  }:
>  
> +let libcxx_args = libcxx; in

Instead of the sequence of `let`-expressions one could also add `@args` after the lambda's formal parameters, and then define `libcxx = if args.libcxx != null then args.libcxx else ...`. Can't say which one is less "wacky". I've seen (and committed) both in nixpkgs
