From: "arminius-smh" <arminius-smh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] widevine-cdm: add aarch64 support
Date: Thu, 13 Feb 2025 13:04:01 +0000
Message-ID: <343393.rc1954458364@nixpkgs.nixlore.dev>
In-Reply-To: <343393.patch.4910bf15877f@nixpkgs.nixlore.dev>
References: <343393@nixpkgs.nixlore.dev> <343393.patch.4910bf15877f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343393#discussion_r1954458364
X-GitHub-Login: arminius-smh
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

```suggestion
  postInstall = ''
    install -vD manifest.json "$out/share/google/chrome/WidevineCdm/manifest.json"
    install -vD LICENSE.txt "$out/share/google/chrome/WidevineCdm/License.txt"
    install -vD libwidevinecdm.so "$out/share/google/chrome/WidevineCdm/_platform_specific/linux_arm64/libwidevinecdm.so"
    mkdir -p "$out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64"
    touch "$out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so"
```
