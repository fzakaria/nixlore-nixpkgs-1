From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Tue, 03 Jun 2025 08:44:00 +0000
Message-ID: <411530.rc2123155460@nixpkgs.nixlore.dev>
In-Reply-To: <411530.rc2121792071@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev> <411530.rc2121792071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#discussion_r2123155460
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/encrypted-dns-server.nix b/nixos/modules/services/networking/encrypted-dns-server.nix
> @@ -0,0 +1,130 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> +        CacheDirectory = "encrypted-dns-server";
> +        DynamicUser = true;
> +        ExecStart = "${pkgs.encrypted-dns-server}/bin/encrypted-dns --config ${cfg.configFile}";
> +        LockPersonality = true;
> +        LogsDirectory = "encrypted-dns-server";

currently not (discussion still pending upstream), so drop it for now and re-add it later if required
