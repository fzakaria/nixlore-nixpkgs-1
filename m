From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Hyper-V fixes, and Enhanced Guest support option
Date: Tue, 18 Jun 2024 03:07:17 +0000
Message-ID: <300418.rc1643678489@nixpkgs.nixlore.dev>
In-Reply-To: <300418.patch.213121951d85@nixpkgs.nixlore.dev>
References: <300418@nixpkgs.nixlore.dev> <300418.patch.213121951d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300418#discussion_r1643678489
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hyperv-guest.nix b/nixos/modules/virtualisation/hyperv-guest.nix
> @@ -25,40 +28,69 @@ in {
> [...]
> +        targets.hyperv-daemons = {
> +          wantedBy = [ "multi-user.target" ];
> +        };
>        };
> -    };
> -  };
> +    }
> +    (mkIf cfg.enable {

```suggestion
    (mkIf cfg.enhancedSession.enable {
```
We don't need to enable `xrdp` without enhanced session, right?
