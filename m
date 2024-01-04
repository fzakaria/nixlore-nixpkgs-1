From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Various eval fixes with `allowAliases = false`
Date: Thu, 04 Jan 2024 18:33:28 +0000
Message-ID: <276112.rc1442120573@nixpkgs.nixlore.dev>
In-Reply-To: <276112.patch.14b118856b8a@nixpkgs.nixlore.dev>
References: <276112@nixpkgs.nixlore.dev> <276112.patch.14b118856b8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276112#discussion_r1442120573
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26695,20 +26692,6 @@ with pkgs;
>  
>    mkchromecast = libsForQt5.callPackage ../applications/networking/mkchromecast { };
>  
> -  # Backwards compatibility.
> -  mod_dnssd = apacheHttpdPackages.mod_dnssd;

This broke building GNOME with aliases disabled, fixed in https://github.com/NixOS/nixpkgs/pull/278744
