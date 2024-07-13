From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oqs-provider: init at 0.6.1
Date: Sat, 13 Jul 2024 08:17:02 +0000
Message-ID: <326373.rc1676784055@nixpkgs.nixlore.dev>
In-Reply-To: <326373.patch.c6c5e5cd67bf@nixpkgs.nixlore.dev>
References: <326373@nixpkgs.nixlore.dev> <326373.patch.c6c5e5cd67bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326373#discussion_r1676784055
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oq/oqs-provider/package.nix b/pkgs/by-name/oq/oqs-provider/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    for dir in "$out" "${openssl.out}"; do
> +      mkdir -p .install/"$(dirname -- "$dir")"
> +      ln -s "$out" ".install/$dir"
> +    done
> +    export DESTDIR="$(realpath .install)"
> +  '';
> +
> +  enableParallelBuilding = true;

```suggestion
```
It's enabled by default for cmake.
