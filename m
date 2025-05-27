From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overseerr: init at 1.34.0
Date: Tue, 27 May 2025 20:54:40 +0000
Message-ID: <399266.rc2110229308@nixpkgs.nixlore.dev>
In-Reply-To: <399266.rc2110168769@nixpkgs.nixlore.dev>
References: <399266@nixpkgs.nixlore.dev> <399266.rc2110168769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399266#discussion_r2110229308
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/overseerr.nix b/nixos/modules/services/misc/overseerr.nix
> @@ -0,0 +1,106 @@
> [...]
> +      allowedTCPPorts = [ cfg.port ];
> +    };
> +
> +    users.users = lib.mkIf (cfg.user == "overseerr") {
> +      overseerr = {
> +        group = cfg.group;
> +        home = cfg.dataDir;
> +        uid = config.ids.uids.overseerr;

TIL! I've changed this to use `DynamicUser` if `cfg.user == "overseerr" && cfg.group == "overseerr"`.

I've left the `user` and `group` options as I think they're useful (I use them to change the service to run under a common `media` user), but I am happy to remove them if you think they're not needed.
