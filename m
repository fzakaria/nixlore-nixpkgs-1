From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: fix build on native FreeBSD
Date: Fri, 17 May 2024 07:24:35 +0000
Message-ID: <311767.rc1604468052@nixpkgs.nixlore.dev>
In-Reply-To: <311767.rc1602787369@nixpkgs.nixlore.dev>
References: <311767@nixpkgs.nixlore.dev> <311767.rc1602787369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311767#discussion_r1604468052
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -478,8 +475,8 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
>    optionalString enableNoSemanticInterposition ''
>      export CFLAGS_NODIST="-fno-semantic-interposition"
>    '' + optionalString (stdenv.buildPlatform.isFreeBSD && stdenv.hostPlatform.isFreeBSD) ''

Well, uname isn't going to work on them anyway, right?  And we don't have any better value for them.
