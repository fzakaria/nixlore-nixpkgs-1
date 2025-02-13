From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] widevine-cdm: add aarch64 support
Date: Thu, 13 Feb 2025 19:25:19 +0000
Message-ID: <343393.rc1955095533@nixpkgs.nixlore.dev>
In-Reply-To: <343393.rc1954458364@nixpkgs.nixlore.dev>
References: <343393@nixpkgs.nixlore.dev> <343393.rc1954458364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343393#discussion_r1955095533
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix b/pkgs/by-name/wi/widevine-cdm/aarch64-linux.nix
> @@ -0,0 +1,46 @@
> [...]
> +    cp squashfs-root/WidevineCdm/manifest.json .
> +    cp squashfs-root/WidevineCdm/LICENSE LICENSE.txt
> +  '';
> +
> +  # Accoring to widevine-installer: "Hack because Chromium hardcodes a check for this right now..."
> +  postInstall = ''
> +    mkdir -p "$out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64"
> +    touch "$out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so"

Done
