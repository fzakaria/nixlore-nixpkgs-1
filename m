From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Tue, 03 Dec 2024 21:06:10 +0000
Message-ID: <357229.rc1868367165@nixpkgs.nixlore.dev>
In-Reply-To: <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1868367165
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
> @@ -0,0 +1,175 @@
> [...]
> +        Options for kanboard's PHPFPM pool.
> +      '';
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    users = {
> +      users = lib.optionalAttrs (cfg.user == "kanboard") {

```suggestion
      users = lib.mkIf (cfg.user == "kanboard") {
```
