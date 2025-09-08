From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-cd-graphical-calamares-cosmic: init
Date: Mon, 08 Sep 2025 18:50:28 +0000
Message-ID: <402741.rc2331091284@nixpkgs.nixlore.dev>
In-Reply-To: <402741.rc2330110054@nixpkgs.nixlore.dev>
References: <402741@nixpkgs.nixlore.dev> <402741.rc2330110054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402741#discussion_r2331091284
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-cosmic.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-cosmic.nix
> @@ -0,0 +1,73 @@
> [...]
> +      "d /home/nixos/.config ${dirsInHomePerms}"
> +      "d /home/nixos/.config/cosmic ${dirsInHomePerms}"
> +      "d /home/nixos/.config/cosmic/com.system76.CosmicAppList ${dirsInHomePerms}"
> +      "d /home/nixos/.config/cosmic/com.system76.CosmicAppList/v1 ${dirsInHomePerms}"
> +      "L+ /home/nixos/.config/cosmic/com.system76.CosmicAppList/v1/favorites ${filesInHomePerms} ${CosmicAppList_favorites}"
> +
> +      # No need to run `cosmic-initial-setup` in the ISO
> +      "f /home/nixos/.config/cosmic-initial-setup-done ${filesInHomePerms} -"

I noticed that but it is a Pop!_OS specific path, not really applicable for NixOS (or any other distro for that matter, really). And since it is using the `option_env!` macro, the `DISABLE_IF_EXISTS` environment path's value is **substituted during compilation**, not runtime. So we'd need an overlay just for the ISO, which I think is quite unnecessary.

Unless I understood the patch incorrectly.
