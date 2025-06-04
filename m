From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Wed, 04 Jun 2025 12:04:12 +0000
Message-ID: <406725.rc2126434345@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2125316082@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2125316082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2126434345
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

Well, I don't fully understand it just yet either. But the nixos firewall adds some rules to the firewall on its own (i.e. it does it without the user specifying those rules in their configuration). I tried a few things like opening ports and adding forwarding rules, but wasn't able to get it to work.

Others in the community have expressed similar sentiment [here](https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-1514360289) and [here](https://github.com/NordSecurity/nordvpn-linux/issues/355#issuecomment-2486424885).

I'm planning to give it another shot this weekend! But I'd like this PR merged to get early feedback asap.
