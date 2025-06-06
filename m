From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Fri, 06 Jun 2025 07:28:15 +0000
Message-ID: <406725.rc2131666980@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2125316082@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2125316082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2131666980
X-GitHub-Login: different-error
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

That fixes it. I didn't know the firewall blocks packets that arrive at a different interface than the one it was sent from :/ Setting `networking.firewall.checkReversePath = "loose";` works. I'll need to do a deep dive and `push -f` later. Thanks for the info!

> I think I've seen and encountered that before when using just wire guard:
> 
> https://discourse.nixos.org/t/solved-wireguard-and-firewall-weirdness/58126/4
> 
> My understanding is that NordVPN also makes use of wire guard as well, no?

Yes, NordVPN uses [nordlynx](https://nordvpn.com/blog/nordlynx-protocol-wireguard/?_gl=1*12qhone*_gcl_au*MTQ0NTI3OTM1My4xNzQ2ODk1NDE2*FPAU*MTQ0NTI3OTM1My4xNzQ2ODk1NDE2*_ga*ODg1OTUyNjM1LjE3NDYzNzcxMDE.*_ga_LEXMJ1N516*czE3NDkxOTMxNDAkbzE0JGcxJHQxNzQ5MTkzMTUwJGo1MCRsMCRoMA..&_ga=2.7585650.1513357716.1749193149-885952635.1746377101&nv_tri=TC_17417062991569665_1746377100332&nv_trs=1749193139884_1749193151580_12_7) which is their modification of wireguard with enhanced privacy.
