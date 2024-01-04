From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Various eval fixes with `allowAliases = false`
Date: Thu, 04 Jan 2024 19:00:07 +0000
Message-ID: <276112.rc1442144367@nixpkgs.nixlore.dev>
In-Reply-To: <276112.rc1442120573@nixpkgs.nixlore.dev>
References: <276112@nixpkgs.nixlore.dev> <276112.rc1442120573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276112#discussion_r1442144367
X-GitHub-Login: lilyinstarlight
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

Ofborg didn't catch it when calculating outpaths because of https://github.com/NixOS/nixpkgs/pull/271123#discussion_r1442134594 as well, by the way (I've been investigating this)
