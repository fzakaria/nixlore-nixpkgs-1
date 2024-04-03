From: "FabianRig" <FabianRig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/technitium-dns-server: init module
Date: Wed, 03 Apr 2024 21:51:12 +0000
Message-ID: <298742.rc1550554928@nixpkgs.nixlore.dev>
In-Reply-To: <298742.rc1550523959@nixpkgs.nixlore.dev>
References: <298742@nixpkgs.nixlore.dev> <298742.rc1550523959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298742#discussion_r1550554928
X-GitHub-Login: FabianRig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/technitium-dns-server.nix b/nixos/modules/services/networking/technitium-dns-server.nix
> @@ -0,0 +1,135 @@
> [...]
> +      description = "Technitium DNS Server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/technitium-dns-server ${stateDir}";
> +
> +        User = cfg.user;

That simplifies the module a lot. My first impression was that a dedicated user would be better. I have changed that to a dynamic user.
