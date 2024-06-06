From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: patch sh path
Date: Thu, 06 Jun 2024 12:02:47 +0000
Message-ID: <317646.rc1629395876@nixpkgs.nixlore.dev>
In-Reply-To: <317646.patch.6ae361cbd244@nixpkgs.nixlore.dev>
References: <317646@nixpkgs.nixlore.dev> <317646.patch.6ae361cbd244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317646#discussion_r1629395876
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

```suggestion
    substituteInPlace lib/os_mon/src/disksup.erl \
      --replace-fail '"sh ' '"${bash}/bin/sh '
```
Currently `substituteInPlace` has `--replace` deprecated.
Suggested usage: `--replace-fail`, `--replace-warn` and `--replace-quiet`
