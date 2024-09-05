From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/orca: init, enable by default on Plasma
Date: Thu, 05 Sep 2024 08:50:52 +0000
Message-ID: <339069.rc1745070710@nixpkgs.nixlore.dev>
In-Reply-To: <339069.patch.69d2dc4d43a6@nixpkgs.nixlore.dev>
References: <339069@nixpkgs.nixlore.dev> <339069.patch.69d2dc4d43a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339069#discussion_r1745070710
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -357,6 +357,8 @@ in
>          isSystem = true;
>        };
>  
> +      services.orca.enable = mkDefault (notExcluded pkgs.orca);

`notExcluded` already contains `mkDefault` since it signifies optionality.
