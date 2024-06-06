From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: patch sh path
Date: Thu, 06 Jun 2024 12:19:40 +0000
Message-ID: <317646.rc1629424707@nixpkgs.nixlore.dev>
In-Reply-To: <317646.rc1629395876@nixpkgs.nixlore.dev>
References: <317646@nixpkgs.nixlore.dev> <317646.rc1629395876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317646#discussion_r1629424707
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -113,6 +114,8 @@ stdenv.mkDerivation ({
>  
>    postPatch = ''
>      patchShebangs make
> +    substituteInPlace lib/os_mon/src/disksup.erl \
> +      --replace '"sh ' '"${bash}/bin/sh '

> This issue only started happening in OTP 26, is generic-builder.nix the best place for it?

As the builder of `erlang` package, that's the place to add this. But if build fails for other Erlang versions, it has to be made conditional. `--replace-fail` can help in knowing if the replacing is failing.
