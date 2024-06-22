From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/65] freebsd: various new packages to support a NixBSD system
Date: Sat, 22 Jun 2024 19:21:39 +0000
Message-ID: <320475.rc1649775677@nixpkgs.nixlore.dev>
In-Reply-To: <320475.patch.e589fdb72dc1@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev> <320475.patch.e589fdb72dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475#discussion_r1649775677
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
> @@ -0,0 +1,54 @@
> [...]
> +  meta = with lib; {
> +    description = "GPU firmware for FreeBSD drm-kmod";
> +    platforms = lib.platforms.freebsd;
> +    license =
> +      lib.optional withAmd licenses.unfreeRedistributableFirmware
> +      # Intel license prohibits modification. this will wrap firmware files in an ELF
> +      ++ lib.optional withIntel licenses.unfree;
> +    sourceProvenance = [ sourceTypes.binaryFirmware ];

```suggestion
  meta = {
    description = "GPU firmware for FreeBSD drm-kmod";
    platforms = lib.platforms.freebsd;
    license =
      lib.optional withAmd lib.licenses.unfreeRedistributableFirmware
      # Intel license prohibits modification. this will wrap firmware files in an ELF
      ++ lib.optional withIntel lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryFirmware ];
```
