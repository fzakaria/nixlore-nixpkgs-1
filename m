From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Thu, 28 Nov 2024 18:06:46 +0000
Message-ID: <357229.rc1862566313@nixpkgs.nixlore.dev>
In-Reply-To: <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1862566313
X-GitHub-Login: getchoo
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

```suggestion
  options.services.kanboard = {
```
`with lib;` [isn't very good practice](https://nix.dev/guides/best-practices#with-scopes). You should instead bring these functions into scope by using `inherit` or use the fully qualified names (i.e., `lib.mkOption`)
