From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor mas package + update from 1.9.0 release -> 2.1.0 release
Date: Wed, 23 Apr 2025 00:59:05 +0000
Message-ID: <400745.rc2055094934@nixpkgs.nixlore.dev>
In-Reply-To: <400745.rc2054689123@nixpkgs.nixlore.dev>
References: <400745@nixpkgs.nixlore.dev> <400745.rc2054689123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400745#discussion_r2055094934
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
> @@ -1,65 +1,84 @@
> [...]
> +  },
> +  releaseSrc ? fetchurl {
> +    url = "https://github.com/mas-cli/mas/releases/download/${repoRev}/mas-${version}.pkg";
> +    hash = "sha256-pT8W/ZdNP7Fv5nyTX9vKbTa2jIk3THN1HVCmuEIibfc=";
> +    name = "mas-${version}.pkg";
> +  },
> +  enableSwiftDylibFix ? false,
> +  masBuildFromSource ? false,

This isn’t a multi‐version package (which is when we have packages for multiple release versions of the same software), just a binary and source packaging of the same software. Since the two have almost nothing in common, they can be separate directories in `pkgs/by-name`. But since there’s no reason to use the binary build if we have a working source build, we should instead just replace `mas` entirely.

I would avoid putting things into the parameters like this. `overrideAttrs` allows monkeypatching if people really want to.
