From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad-vpn: build from source, inherit mullvad version
Date: Mon, 27 Jul 2026 12:53:54 +0000
Message-ID: <414831.rc3657230731@nixpkgs.nixlore.dev>
In-Reply-To: <414831.rc3657034518@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev> <414831.rc3657034518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831#discussion_r3657230731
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

Mullvad depends on resolved if I'm not mistaken so this should probably not be an optional, but the module should just enable resolved
