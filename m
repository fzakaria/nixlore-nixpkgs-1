From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/e-imzo: initialize module
Date: Sun, 30 Mar 2025 13:08:27 +0000
Message-ID: <393835.rc2020152689@nixpkgs.nixlore.dev>
In-Reply-To: <393835.rc2020152341@nixpkgs.nixlore.dev>
References: <393835@nixpkgs.nixlore.dev> <393835.rc2020152341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393835#discussion_r2020152689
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

Oh, looks like it must run as root. In that case, please still specify it, to make this more explicit.
