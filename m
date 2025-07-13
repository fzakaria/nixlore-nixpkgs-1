From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] graalvm-oracle: 23.0.2 -> 24
Date: Sun, 13 Jul 2025 23:40:12 +0000
Message-ID: <423088.rc2203628717@nixpkgs.nixlore.dev>
In-Reply-To: <423088.rc2203581958@nixpkgs.nixlore.dev>
References: <423088@nixpkgs.nixlore.dev> <423088.rc2203581958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423088#discussion_r2203628717
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/default.nix b/pkgs/development/compilers/graalvm/default.nix
> @@ -23,11 +23,17 @@ lib.makeScope pkgs.newScope (
> [...]
>  
> -    graalvm-oracle_23 = self.callPackage ./graalvm-oracle { version = "23"; };
> -    graalvm-oracle_17 = self.callPackage ./graalvm-oracle { version = "17"; };
> -    graalvm-oracle = self.graalvm-oracle_23;
> +    graalvm-oracle_24 =
> +      (self.callPackage ./graalvm-oracle { version = "24"; }).overrideAttrs
> +        (oldAttrs: {
> +          autoPatchelfIgnoreMissingDeps = [ "libonnxruntime.so.1.18.0" ];

Hmm. I don't understand what is going on here at all. What do you mean by "not reliable"?
