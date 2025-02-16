From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: fix pg_config --libdir
Date: Sun, 16 Feb 2025 12:51:27 +0000
Message-ID: <382380.rc1957319143@nixpkgs.nixlore.dev>
In-Reply-To: <382380.patch.4b1914205359@nixpkgs.nixlore.dev>
References: <382380@nixpkgs.nixlore.dev> <382380.patch.4b1914205359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382380#discussion_r1957319143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
> @@ -111,7 +113,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # To prevent a "pg_config: could not find own program executable" error, we fake
> +    # pg_config in the default output.
> +    mkdir -p "$out/bin"
> +    cat << EOF > "$out/bin/pg_config" && chmod +x "$out/bin/pg_config"
> +    #!${stdenv.shell}
> +    echo The real pg_config can be found in the -dev output.
> +    exit 1
> +    EOF

```suggestion
    cat << EOF > "$out/bin/pg_config"
    #!${stdenv.shell}
    echo The real pg_config can be found in the -dev output.
    exit 1
    EOF
    chmod +x "$out/bin/pg_config"
```
