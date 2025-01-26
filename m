From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: refactor `postgresqlVersions` attribute & tests
Date: Sun, 26 Jan 2025 17:45:59 +0000
Message-ID: <377048.rc1929829933@nixpkgs.nixlore.dev>
In-Reply-To: <377048.patch.eb96c8dc5b69@nixpkgs.nixlore.dev>
References: <377048@nixpkgs.nixlore.dev> <377048.patch.eb96c8dc5b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377048#discussion_r1929829933
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -32,6 +32,9 @@ let
> [...]
>    libpq = self.callPackage ./libpq.nix { };
>  
> -in
> -# variations without and with JIT
> -(mkAttributes false) // (mkAttributes true) // { inherit libpq; }
> +in {
> +  # variations without and with JIT
> +  servers = mkAttributes false // mkAttributes true;

If we stick to the "server" part, then:

```suggestion
  server = mkAttributes false // mkAttributes true;
```

I'd make this singular, because it's not multiple servers that we are dealing here but multiple packages of the category "server".
