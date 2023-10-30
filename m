From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Mon, 30 Oct 2023 07:28:27 +0000
Message-ID: <263188.rc1375768440@nixpkgs.nixlore.dev>
In-Reply-To: <263188.patch.f1ec9a31bbb1@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev> <263188.patch.f1ec9a31bbb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#discussion_r1375768440
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/livebook.nix b/nixos/modules/services/development/livebook.nix
> @@ -0,0 +1,86 @@
> [...]
> +    enableUserService = mkEnableOption "a user service for Livebook";
> +
> +    environmentFile = mkOption {
> +      type = types.path;
> +      description = lib.mdDoc ''
> +        Environment file as defined in {manpage}`systemd.exec(5)` passed to the service.
> +
> +        This must contain at least `LIVEBOOK_PASSWORD`.  See `livebook server --help` for

```suggestion
        This must contain at least `LIVEBOOK_PASSWORD` or `LIVEBOOK_TOKEN_ENABLED=false`.  See `livebook server --help` for
```
