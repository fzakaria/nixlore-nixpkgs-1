From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Sat, 30 Mar 2024 20:18:48 +0000
Message-ID: <292472.rc1545491376@nixpkgs.nixlore.dev>
In-Reply-To: <292472.patch.8612ed1ee9be@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.patch.8612ed1ee9be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1545491376
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -169,11 +151,11 @@ in
>          '';
>        };
>  
> -      extraConfig = mkOption {
> -        type = types.lines;
> -        default = "";

I don't know if this is a de facto standard, but even if many modules are moved to `settings`, often they also retain `extraConfig`. Some new modules are still adding `extraConfig`.

The benefit of this is obvious: we cannot predict that we will always generate configs for users that meet their exact needs. Some exceptions may occur inadvertently, so a guaranteed option is always good.
