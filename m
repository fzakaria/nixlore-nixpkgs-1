From: "plebhash" <plebhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lianad: init at 6.0
Date: Fri, 02 Aug 2024 16:26:38 +0000
Message-ID: <323696.rc1702071128@nixpkgs.nixlore.dev>
In-Reply-To: <323696.rc1692446507@nixpkgs.nixlore.dev>
References: <323696@nixpkgs.nixlore.dev> <323696.rc1692446507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323696#discussion_r1702071128
X-GitHub-Login: plebhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-6r8G4sO/aDO5VyJbmbdFz3W2b8ZmulXJZtnz8IAwcaU=";
> +
> +  buildInputs = [ systemd ];
> +
> +  postInstall = ''
> +    install -Dm0644 ./contrib/lianad_config_example.toml $out/etc/liana/config.toml

can you elaborate? my testing rationale is based on the contents of `result` after running `nix-build -A lianad`:

```
result
├── bin
│   ├── liana-cli
│   └── lianad
└── etc
    └── liana
        └── config.toml
```
