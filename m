From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedify: init at 15.6.4-12495
Date: Tue, 22 Jul 2025 21:45:37 +0000
Message-ID: <415937.rc2223890418@nixpkgs.nixlore.dev>
In-Reply-To: <415937.patch.1c26e0e7a9b5@nixpkgs.nixlore.dev>
References: <415937@nixpkgs.nixlore.dev> <415937.patch.1c26e0e7a9b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415937#discussion_r2223890418
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/speedify.nix b/nixos/modules/services/networking/speedify.nix
> @@ -0,0 +1,59 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [
> +        "network.target"
> +        "network-online.target"
> +      ];
> +      after = [
> +        "network-online.target"
> +        "NetworkManager.service"

Should this be made conditional on networkmanager being enabled?
