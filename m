From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/siyuan: init module
Date: Sat, 21 Sep 2024 05:17:59 +0000
Message-ID: <323617.rc1769478362@nixpkgs.nixlore.dev>
In-Reply-To: <323617.rc1677172824@nixpkgs.nixlore.dev>
References: <323617@nixpkgs.nixlore.dev> <323617.rc1677172824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323617#discussion_r1769478362
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/siyuan.nix b/nixos/modules/services/web-apps/siyuan.nix
> @@ -0,0 +1,83 @@
> [...]
> +    in
> +    mkIf cfg.enable {
> +      systemd.services.siyuan = {
> +        description = "Siyuan Service";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "networking.target" ];
> +        serviceConfig = {
> +          ExecStart = lib.getExe startScript;

Why? Is there recommendation written down somewhere telling that one should do that instead?
