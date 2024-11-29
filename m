From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Fri, 29 Nov 2024 12:07:40 +0000
Message-ID: <357229.rc1863428737@nixpkgs.nixlore.dev>
In-Reply-To: <357229.rc1862566313@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.rc1862566313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1863428737
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
> @@ -0,0 +1,137 @@
> [...]
> +  cfg = config.services.kanboard;
> +
> +  toStringAttrs = attrs: lib.attrsets.mapAttrs (k: v: toString v) attrs;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ yzx9 ];
> +
> +  options.services.kanboard = with lib; {

I’ve simplified most of the `with lib`, except for with `lib.types`, because I believe using with `lib.types` within a limited scope keeps things simple and unambiguous. However, I’m happy to adjust if you think we should strictly follow best practices.

Use:

```nix
with lib.types;
attrsOf (oneOf [
  str
  int
  bool
]);
```

Not use:

```nix
lib.types.attrsOf (
  lib.types.oneOf [
    lib.types.str
    lib.types.int
    lib.types.bool
  ]
);
```
