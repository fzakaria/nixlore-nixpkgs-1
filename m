From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mycelium: init
Date: Tue, 19 Mar 2024 15:31:47 +0000
Message-ID: <296949.rc1530621261@nixpkgs.nixlore.dev>
In-Reply-To: <296949.patch.b82a5ef76415@nixpkgs.nixlore.dev>
References: <296949@nixpkgs.nixlore.dev> <296949.patch.b82a5ef76415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296949#discussion_r1530621261
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mycelium.nix b/nixos/modules/services/networking/mycelium.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +    systemd.services.mycelium = {
> +      description = "Mycelium network";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [
> +        cfg.keyFile
> +      ];

```suggestion
      ];
      
      unitConfig.Documentation = "https://github.com/threefoldtech/mycelium";
```
