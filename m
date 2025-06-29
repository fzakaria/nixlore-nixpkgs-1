From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: set SSL_CERT_FILE based on finalAttrs
Date: Sun, 29 Jun 2025 18:45:25 +0000
Message-ID: <420978.rc2173857616@nixpkgs.nixlore.dev>
In-Reply-To: <420978.patch.92915a2c03e1@nixpkgs.nixlore.dev>
References: <420978@nixpkgs.nixlore.dev> <420978.patch.92915a2c03e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420978#discussion_r2173857616
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix
> @@ -22,4 +24,34 @@
> [...]
> +        outputHash = "";
> +      };
> +    in
> +    runCommand "test-fetchurl-override" { } ''
> +      touch $out
> +      # Make sure TLS verification is disabled in src, as it has a valid hash
> +      if [ "${src.SSL_CERT_FILE}" != "/no-cert-file.crt" ]; then
> +        echo "Unexpected value for src.SSL_CERT_FILE: ${src.SSL_CERT_FILE}" 2>&1

```suggestion
        echo "Unexpected value for src.SSL_CERT_FILE: ${src.SSL_CERT_FILE}" >&2
```
I assume this is what you meant to do here.
