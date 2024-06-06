From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: patch sh path
Date: Thu, 06 Jun 2024 12:58:36 +0000
Message-ID: <317646.rc1629491918@nixpkgs.nixlore.dev>
In-Reply-To: <317646.rc1629395876@nixpkgs.nixlore.dev>
References: <317646@nixpkgs.nixlore.dev> <317646.rc1629395876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317646#discussion_r1629491918
X-GitHub-Login: liamdiprose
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

`--replace-fail` adopted in Latest change: https://github.com/NixOS/nixpkgs/commit/1fb5d39d1d19dc9fb525b90c2c382e80a7392b66
