From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handheld-daemon: 3.6.1 -> 3.7.0
Date: Thu, 05 Dec 2024 16:40:22 +0000
Message-ID: <361364.rc1871728750@nixpkgs.nixlore.dev>
In-Reply-To: <361364.patch.2cf68f2bf376@nixpkgs.nixlore.dev>
References: <361364@nixpkgs.nixlore.dev> <361364.patch.2cf68f2bf376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361364#discussion_r1871728750
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -1,63 +1,96 @@
> [...]
> +    let
> +      udevadm = lib.getExe' systemd "udevadm";
> +    in
> +    ''
> +      # handheld-daemon contains a fork of the python module `hid`, so this hook
> +      # is borrowed from the `hid` derivation.
> +      hidapi=${lib.getLib hidapi}/lib/
> +      test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }

This test and comment are holdovers from the `hid` derivation.  Since you've changed so much, you can probably remove them here (and might want to open a PR for that package with similar changes to what you've done here).
