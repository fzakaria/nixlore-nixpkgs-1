From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/e-imzo: initialize module
Date: Sun, 30 Mar 2025 17:19:35 +0000
Message-ID: <393835.rc2020204535@nixpkgs.nixlore.dev>
In-Reply-To: <393835.rc2020152341@nixpkgs.nixlore.dev>
References: <393835@nixpkgs.nixlore.dev> <393835.rc2020152341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393835#discussion_r2020204535
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
> @@ -0,0 +1,39 @@
> [...]
> +      description = "E-IMZO, uzbek state web signing service";
> +      documentation = [ "https://github.com/xinux-org/e-imzo" ];
> +
> +      after = [ "network-online.target" "graphical.target" ];
> +      wants = [ "network-online.target" "graphical.target" ];
> +      wantedBy = [ "default.target" ];
> +
> +      serviceConfig = {

Oh, yes you are right. Since you used `systemd.user.services` it will be per-user. Nevermind my comment then, it's okay.
