From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expand-response-params: Fix windows build
Date: Thu, 12 Sep 2024 20:21:53 +0000
Message-ID: <341299.rc1757533528@nixpkgs.nixlore.dev>
In-Reply-To: <341299.patch.be13e1b4043e@nixpkgs.nixlore.dev>
References: <341299@nixpkgs.nixlore.dev> <341299.patch.be13e1b4043e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341299#discussion_r1757533528
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/expand-response-params/default.nix b/pkgs/build-support/expand-response-params/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation {
>    '';
>    installPhase = ''
>      mkdir -p $prefix/bin
> -    mv expand-response-params $prefix/bin/
> +    mv expand-response-params${stdenv.hostPlatform.extensions.executable} $prefix/bin/

Doesn't build phase need to use this with the `-o` to `$CC` too?
