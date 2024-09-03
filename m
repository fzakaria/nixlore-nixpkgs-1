From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] fetchFromGitHub add LFS support & Spacenav updates
Date: Tue, 03 Sep 2024 19:47:41 +0000
Message-ID: <263120.rc1742595038@nixpkgs.nixlore.dev>
In-Reply-To: <263120.patch.896663ce9685@nixpkgs.nixlore.dev>
References: <263120@nixpkgs.nixlore.dev> <263120.patch.896663ce9685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263120#discussion_r1742595038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/spacenavd.nix b/nixos/modules/services/hardware/spacenavd.nix
> @@ -13,12 +13,7 @@ in {
> [...]
> -      description = "Daemon for the Spacenavigator 6DOF mice by 3Dconnexion";
> -      wantedBy = [ "graphical.target" ];
> -      serviceConfig = {
> -        ExecStart = "${pkgs.spacenavd}/bin/spacenavd -d -l syslog";
> -      };
> -    };
> +    systemd.packages = [pkgs.spacenavd];
> +    systemd.services.spacenavd.enable = true;

```suggestion
    systemd = {
      packages = [ pkgs.spacenavd ];
      services.spacenavd.enable = true;
    };
```
