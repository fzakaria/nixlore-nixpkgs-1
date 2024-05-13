From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: drop replication_mode setting
Date: Mon, 13 May 2024 07:47:32 +0000
Message-ID: <309643.rc1598021749@nixpkgs.nixlore.dev>
In-Reply-To: <309643.patch.aa64bb27bab9@nixpkgs.nixlore.dev>
References: <309643@nixpkgs.nixlore.dev> <309643.patch.aa64bb27bab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309643#discussion_r1598021749
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -71,6 +64,19 @@ in
>    };

Try using `lib.mkRemovedOptionModule` instead, though I'm not sure if that works with submodules (`mkRenamedOptionModule` doesn't, see #96006). This might also need to be moved into the submodule itself

```nix
{
  imports = [
    (lib.mkRemovedOptionModule ["services" "garage" "settings" "replication_mode"] ''
      Garage requires an explicit replication factor to be set since version 1.0.0.
        
      Please set `services.garage.settings.replication_factor` to 1 explicitly to preserve the previous behavior.
      See https://git.deuxfleurs.fr/Deuxfleurs/garage/src/tag/v1.0.0/doc/book/reference-manual/configuration.md#replication_factor for more info.
    '')
  ];
    
  config = mkIf cfg.enable {
    # ...
  }
}
```
