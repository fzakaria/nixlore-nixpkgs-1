From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedify: init at 15.6.4-12495
Date: Fri, 25 Jul 2025 06:38:19 +0000
Message-ID: <415937.rc2230277528@nixpkgs.nixlore.dev>
In-Reply-To: <415937.rc2223890418@nixpkgs.nixlore.dev>
References: <415937@nixpkgs.nixlore.dev> <415937.rc2223890418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415937#discussion_r2230277528
X-GitHub-Login: Zahrun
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

Seems to work as expected, I added it to the PR
