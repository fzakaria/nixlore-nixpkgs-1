From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _9base: fix build on x86_64-darwin
Date: Sun, 21 Jan 2024 21:08:48 +0000
Message-ID: <282669.rc1461129132@nixpkgs.nixlore.dev>
In-Reply-To: <282669.patch.86a86c16927a@nixpkgs.nixlore.dev>
References: <282669@nixpkgs.nixlore.dev> <282669.patch.86a86c16927a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282669#discussion_r1461129132
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_9/_9base/package.nix b/pkgs/by-name/_9/_9base/package.nix
> @@ -47,6 +47,9 @@ stdenv.mkDerivation {
>      # hide really common warning that floods the logs:
>      #   warning: #warning "_BSD_SOURCE and _SVID_SOURCE are deprecated, use _DEFAULT_SOURCE"
>      "-D_DEFAULT_SOURCE"
> +  ] ++ lib.optionals stdenv.cc.isClang [
> +    # error: call to undeclared function 'p9mbtowc'; ISO C99 and later do not support implicit function declarations
> +    "-Wno-error=implicit-function-declaration"
>    ];
>    LDFLAGS = lib.optionalString enableStatic "-static";

unrelated but it should be under `env.`
