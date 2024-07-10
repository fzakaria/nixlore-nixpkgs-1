From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] krb5: merge krb5 and libkrb5 with krb5.lib output
Date: Wed, 10 Jul 2024 19:22:36 +0000
Message-ID: <325926.rc1672825451@nixpkgs.nixlore.dev>
In-Reply-To: <325926.patch.311277204d03@nixpkgs.nixlore.dev>
References: <325926@nixpkgs.nixlore.dev> <325926.patch.311277204d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325926#discussion_r1672825451
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
> @@ -83,34 +83,32 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # Disable _multioutDocs in stdenv by overriding it to be a no-op.
> +  # We do this because $lib has its own docs and we don't want to squash them into $out.
> +  preFixup = ''
> +    _multioutDocs() {
> +      echo Skipping multioutDocs
> +    }
> +  '';

We could also have a doc output, but I am not sure whether that would be better.
