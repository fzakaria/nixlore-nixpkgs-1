From: "Blatzar" <Blatzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Thu, 05 Jun 2025 21:38:13 +0000
Message-ID: <406725.rc2130503761@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2125316082@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2125316082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2130503761
X-GitHub-Login: Blatzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.md b/nixos/modules/services/networking/nordvpn.md
> @@ -0,0 +1,56 @@
> [...]
> +{
> +  services.nordvpn.enable = true;
> +  networking.firewall.enable = false;
> +}
> +```
> +
> +Currently, the NixOS firewall must be disabled to connect to the NordVPN service,
> +as its rules conflict with NordVPN’s firewall requirements.

By extensively checking my own working config I was able to narrow down the fix to: Setting [networking.firewall.checkReversePath](https://mynixos.com/nixpkgs/option/networking.firewall.checkReversePath) to false. This way I can keep my firewall on while using nordvpn. I do not know the security implications of this, but it is worth further investigating.
