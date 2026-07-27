From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad-vpn: build from source, inherit mullvad version
Date: Mon, 27 Jul 2026 15:07:59 +0000
Message-ID: <414831.rc3658419493@nixpkgs.nixlore.dev>
In-Reply-To: <414831.rc3657034518@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev> <414831.rc3657034518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831#discussion_r3658419493
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
> @@ -5,103 +5,115 @@
> [...]
> +        wants = [
> +          "network.target"
> +          "network-online.target"
> +        ];
> +        after = [
> +          "network-online.target"
> +          "NetworkManager.service"
> +          "systemd-resolved.service"

I did that and then I realised an assertion wouldn't be correct here as Mullvad technically works without resolved, it just prefers to use it, thus `lib.mkDefault` is ideal.
