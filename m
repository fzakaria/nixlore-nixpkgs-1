From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: fix build on native FreeBSD
Date: Wed, 15 May 2024 08:36:47 +0000
Message-ID: <311767.rc1601198342@nixpkgs.nixlore.dev>
In-Reply-To: <311767.patch.948d0cf589ee@nixpkgs.nixlore.dev>
References: <311767@nixpkgs.nixlore.dev> <311767.patch.948d0cf589ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311767#discussion_r1601198342
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -469,15 +477,18 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
>    # https://fedoraproject.org/wiki/Changes/PythonNoSemanticInterpositionSpeedup
>    optionalString enableNoSemanticInterposition ''
>      export CFLAGS_NODIST="-fno-semantic-interposition"
> +  '' + optionalString (stdenv.buildPlatform.isFreeBSD && stdenv.hostPlatform.isFreeBSD) ''
> +    sed -E -i -e 's/uname -p/uname -m/g' -e 's/uname -r/echo/g' config.guess
> +    sed -E -i -e 's/uname -p/uname -m/g' -e 's/uname -r/echo/g' configure

If we're patching these anyway, why not just patch them to a static string and not bother with deterministic uname?
