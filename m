From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oncall: init at 2.1.7; nixos/oncall: init
Date: Mon, 07 Apr 2025 19:26:42 +0000
Message-ID: <388723.rc2031882188@nixpkgs.nixlore.dev>
In-Reply-To: <388723.patch.ce6e5f037a83@nixpkgs.nixlore.dev>
References: <388723@nixpkgs.nixlore.dev> <388723.patch.ce6e5f037a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388723#discussion_r2031882188
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/oncall.nix b/nixos/modules/services/web-apps/oncall.nix
> @@ -0,0 +1,186 @@
> [...]
> +        type = "emperor";
> +        vassals = {
> +          oncall = {
> +            type = "normal";
> +            env = [
> +              "PYTHONPATH=${pkgs.oncall.pythonPath}"
> +              "ONCALL_EXTRA_CONFIG=${lib.concatStringsSep "," ([ configFile ] ++ cfg.secrets)}"
> +              "STATIC_ROOT=/var/lib/oncall"

nit: use systemd specifiers if that works for env

https://www.freedesktop.org/software/systemd/man/latest/systemd.unit.html#Specifiers
