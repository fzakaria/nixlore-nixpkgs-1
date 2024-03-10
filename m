From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: assert coreCompression -> !purgeNixReferences
Date: Sun, 10 Mar 2024 19:39:52 +0000
Message-ID: <292691.rc1518968234@nixpkgs.nixlore.dev>
In-Reply-To: <292691.rc1513583530@nixpkgs.nixlore.dev>
References: <292691@nixpkgs.nixlore.dev> <292691.rc1513583530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292691#discussion_r1518968234
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -94,7 +94,14 @@ stdenv.mkDerivation (self: rec {
>        strace
>      ]
>    );
> -  buildInputs = lib.optionals coreCompression [ zstd ];
> +  buildInputs = lib.optionals coreCompression (
> +    # Declare at the point of actual use in case the caller wants to override
> +    # buildInputs to sidestep this.
> +    assert lib.assertMsg (!purgeNixReferences) ''

I've thought about it and I'm going to leave it an assert, because it's so easy to overrule, and so unlikely to get hit accidentally. It's worth it to fail loudly here and force the user to explicitly address the situation so they don't get caught off guard.
