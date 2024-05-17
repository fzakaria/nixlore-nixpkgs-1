From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: fix build on native FreeBSD
Date: Fri, 17 May 2024 18:19:09 +0000
Message-ID: <311767.rc1605400047@nixpkgs.nixlore.dev>
In-Reply-To: <311767.patch.948d0cf589ee@nixpkgs.nixlore.dev>
References: <311767@nixpkgs.nixlore.dev> <311767.patch.948d0cf589ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311767#discussion_r1605400047
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -469,15 +474,17 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
>    # https://fedoraproject.org/wiki/Changes/PythonNoSemanticInterpositionSpeedup
>    optionalString enableNoSemanticInterposition ''
>      export CFLAGS_NODIST="-fno-semantic-interposition"
> +    sed -E -i -e 's/uname -r/echo/g' -e 's/uname -n/echo nixpkgs/g' config.guess
> +    sed -E -i -e 's/uname -r/echo/g' -e 's/uname -n/echo nixpkgs/g' configure

Guessing this is not supposed to be inside the `enableNoSemanticInterposition` branch?
