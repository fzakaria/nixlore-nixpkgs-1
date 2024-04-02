From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests.networking: refactor and add NetworkManager support
Date: Tue, 02 Apr 2024 00:12:15 +0000
Message-ID: <292472.rc1546989126@nixpkgs.nixlore.dev>
In-Reply-To: <292472.rc1545491376@nixpkgs.nixlore.dev>
References: <292472@nixpkgs.nixlore.dev> <292472.rc1545491376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292472#discussion_r1546989126
X-GitHub-Login: lf-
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

it would be possible to say, have extraConfig that gets smacked on the very end of the file, which is what `nix.settings` did, in spite of having structured config as the primary method, to allow for migration. Personally I am fine either way, the only real argument to not breaking it immediately and hard is to give time to migrate (especially for any downstream modules that need to be cross compatible across NixOS versions), but I don't think this is terrifically critical.
