From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] oncall: init at 2.1.7; nixos/oncall: init
Date: Sat, 10 May 2025 21:12:53 +0000
Message-ID: <388723.rc2083291258@nixpkgs.nixlore.dev>
In-Reply-To: <388723.rc2031882188@nixpkgs.nixlore.dev>
References: <388723@nixpkgs.nixlore.dev> <388723.rc2031882188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388723#discussion_r2083291258
X-GitHub-Login: onny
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

doesn't seem to work here since this is uwsgi specific configuration which doesnÄt seem to support these specifiers :(
