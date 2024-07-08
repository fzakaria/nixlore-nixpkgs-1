From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/glance: init module
Date: Mon, 08 Jul 2024 04:40:32 +0000
Message-ID: <323743.rc1667982051@nixpkgs.nixlore.dev>
In-Reply-To: <323743.patch.00e9e54702c7@nixpkgs.nixlore.dev>
References: <323743@nixpkgs.nixlore.dev> <323743.patch.00e9e54702c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323743#discussion_r1667982051
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/glance.nix b/nixos/modules/services/web-apps/glance.nix
> @@ -0,0 +1,135 @@
> [...]
> +    port = lib.mkOption {
> +      description = "Glance port to listen on";
> +      default = 8080;
> +      type = types.port;
> +    };
> +
> +    settings = mkOption {
> +      type = settingsFormat.type;

Maybe we could place these options within `settings`? It would remove the need for the `recursiveUpdate` further down.

```suggestion
    settings = mkOption {
      type = lib.types.submodule {
        freeformType = settingsFormat.type;
        options = {
          host = lib.mkOption {
            description = "Glance bind address";
            default = "127.0.0.1";
            type = types.str;
          };

          port = lib.mkOption {
            description = "Glance port to listen on";
            default = 8080;
            type = types.port;
          };
        };
      };
```
