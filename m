From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/harmonia: test if extra-allowed-users works
Date: Wed, 22 Nov 2023 08:14:29 +0000
Message-ID: <268303.rc1401657576@nixpkgs.nixlore.dev>
In-Reply-To: <268303.rc1401003339@nixpkgs.nixlore.dev>
References: <268303@nixpkgs.nixlore.dev> <268303.rc1401003339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268303#discussion_r1401657576
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/harmonia.nix b/nixos/tests/harmonia.nix
> @@ -13,6 +13,9 @@
>  
>        networking.firewall.allowedTCPPorts = [ 5000 ];
>        system.extraDependencies = [ pkgs.emptyFile ];
> +
> +      # check that extra-allowed-users is effective for harmonia
> +      nix.settings.allowed-users = [];

Is this not done in:

```
    client01.succeed("nix-store --realise ${pkgs.emptyFile} --store /root/other-store")
```
?
