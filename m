From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprine: init at 2.60.1
Date: Thu, 22 Aug 2024 12:04:16 +0000
Message-ID: <332468.rc1726927488@nixpkgs.nixlore.dev>
In-Reply-To: <332468.patch.910e535cde54@nixpkgs.nixlore.dev>
References: <332468@nixpkgs.nixlore.dev> <332468.patch.910e535cde54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332468#discussion_r1726927488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caprine/package.nix b/pkgs/by-name/ca/caprine/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  buildNpmPackage,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +  electron,
> +}:
> +
> +let
> +  electronDist = electron + (if stdenv.isDarwin then "/Applications" else "/libexec/electron");

IMO we should move this to electron.passthru
