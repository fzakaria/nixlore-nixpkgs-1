From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Sat, 30 Nov 2024 03:09:07 +0000
Message-ID: <357229.rc1864059906@nixpkgs.nixlore.dev>
In-Reply-To: <357229.rc1862566313@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.rc1862566313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1864059906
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

This is totally fine. `lib.types` is a much narrower scope than all of `lib`, and there aren't any other namespaces being referred to here -- which is like the perfect case to use `with ...;`
