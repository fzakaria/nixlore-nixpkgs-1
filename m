From: "LoCrealloc" <LoCrealloc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Wed, 30 Apr 2025 07:04:20 +0000
Message-ID: <354032.rc2067988108@nixpkgs.nixlore.dev>
In-Reply-To: <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2067988108
X-GitHub-Login: LoCrealloc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
> @@ -13,21 +13,40 @@
> [...]
> +        {
> +          management = "netbird-mgmt";
> +          signal = "netbird-signal";
> +          relay = "netbird-relay";
> +        }
> +      else
> +        { }
> +    );

```suggestion
lib.attrsets.mergeAttrsList [
    (lib.attrsets.optionalAttrs ui {
      "client/ui" = "netbird-ui";
    })
    (lib.attrsets.optionalAttrs client {
      client = "netbird";
    })
    (lib.attrsets.optionalAttrs server {
      management = "netbird-mgmt";
      signal = "netbird-signal";
      relay = "netbird-relay";
    })
  ];
```
