From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] speedify: init at 15.6.4-12495
Date: Fri, 25 Jul 2025 05:31:27 +0000
Message-ID: <415937.rc2230183919@nixpkgs.nixlore.dev>
In-Reply-To: <415937.rc2223890418@nixpkgs.nixlore.dev>
References: <415937@nixpkgs.nixlore.dev> <415937.rc2223890418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415937#discussion_r2230183919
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

Mullvad has it non-conditional https://github.com/NixOS/nixpkgs/blob/2aa78e24b5bab00270924557648e65380c291644/nixos/modules/services/networking/mullvad-vpn.nix#L58-L62

I guess we can change it to
```
after = [
  "network-online.target"
] ++ lib.optional config.networking.networkmanager.enable "NetworkManager.service";
  ```
