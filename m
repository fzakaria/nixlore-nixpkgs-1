From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: fix build with gcc14
Date: Sat, 04 Jan 2025 00:00:38 +0000
Message-ID: <370260.rc1902243632@nixpkgs.nixlore.dev>
In-Reply-To: <370260.patch.e230ac0a3c81@nixpkgs.nixlore.dev>
References: <370260@nixpkgs.nixlore.dev> <370260.patch.e230ac0a3c81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370260#discussion_r1902243632
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcfldd/package.nix b/pkgs/by-name/dc/dcfldd/package.nix
> @@ -4,15 +4,23 @@
> [...]
> +
> +  # gcc14 is more strict
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-Wno-error=implicit-function-declaration"
> +    "-Wno-error=implicit-int"
> +  ];
> +
>    meta = with lib; {

Remove with lib
