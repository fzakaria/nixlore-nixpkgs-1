From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Sat, 28 Jun 2025 15:27:12 +0000
Message-ID: <420680.rc2173350346@nixpkgs.nixlore.dev>
In-Reply-To: <420680.patch.e4e1cc33fe66@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev> <420680.patch.e4e1cc33fe66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#discussion_r2173350346
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avalanche-cli/package.nix b/pkgs/by-name/av/avalanche-cli/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nix-update-script,
> +  blst,
> +  libusb1,
> +}:
> +let
> +  emulatorAvailable = stdenv.hostPlatform.emulatorAvailable buildPackages;
> +  emulator = stdenv.hostPlatform.emulator buildPackages;
> +in

Nah, these two should go in that optionalString as the manual describes, so that `emulator` is evaluated ONLY when emulator is available, and, when it's not, the completion generation will be just skipped. In the recipe you wrote, the package won't eval AT ALL in case emulator is not available
