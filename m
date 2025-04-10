From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oncall: init at 2.1.7; nixos/oncall: init
Date: Thu, 10 Apr 2025 15:43:56 +0000
Message-ID: <388723.rc2037715869@nixpkgs.nixlore.dev>
In-Reply-To: <388723.rc2031878001@nixpkgs.nixlore.dev>
References: <388723@nixpkgs.nixlore.dev> <388723.rc2031878001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388723#discussion_r2037715869
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/oncall.nix b/nixos/modules/services/web-apps/oncall.nix
> @@ -0,0 +1,186 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +
> +    services.oncall.settings = lib.mkMerge [
> +      ({
> +        debug = lib.mkDefault false;
> +        require_auth = lib.mkDefault true;
> +        auth.debug = lib.mkDefault false;
> +      })

`debug` and `auth.debug` are more or less development flags, should we expose these options in the submodule?
