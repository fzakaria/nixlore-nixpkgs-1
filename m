From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Tue, 24 Oct 2023 20:08:38 +0000
Message-ID: <263188.rc1370758760@nixpkgs.nixlore.dev>
In-Reply-To: <263188.patch.f1ec9a31bbb1@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.patch.f1ec9a31bbb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1370758760
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,101 @@
> [...]
> +        The environment to pass to the Livebook service.  You need to set at least
> +        `LIVEBOOK_PASSWORD`.  See `livebook server --help` for other options.
> +      '';
> +      example = {
> +        LIVEBOOK_PASSWORD = "a password at least 30 characters long";
> +        LIVEBOOK_PORT = 30123;
> +      };
> +    };

Could we make this take an `environmentFile` instead? It makes it a lot easier to provide secrets without putting the secrets in the nix store.
