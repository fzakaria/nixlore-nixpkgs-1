From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: fix build on native FreeBSD
Date: Thu, 16 May 2024 07:46:31 +0000
Message-ID: <311767.rc1602787369@nixpkgs.nixlore.dev>
In-Reply-To: <311767.patch.948d0cf589ee@nixpkgs.nixlore.dev>
References: <311767@nixpkgs.nixlore.dev> <311767.patch.948d0cf589ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311767#discussion_r1602787369
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -478,8 +475,8 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
>    optionalString enableNoSemanticInterposition ''
>      export CFLAGS_NODIST="-fno-semantic-interposition"
>    '' + optionalString (stdenv.buildPlatform.isFreeBSD && stdenv.hostPlatform.isFreeBSD) ''

Any reason not to make this unconditional?
