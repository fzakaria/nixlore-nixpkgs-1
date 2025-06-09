From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.rtl8852bu: unstable-2024-05-25 -> unstable-2025-05-18; unbreak
Date: Mon, 09 Jun 2025 06:01:43 +0000
Message-ID: <410551.rc2135083487@nixpkgs.nixlore.dev>
In-Reply-To: <410551.patch.623aad6e2338@nixpkgs.nixlore.dev>
References: <410551@nixpkgs.nixlore.dev> <410551.patch.623aad6e2338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410551#discussion_r2135083487
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtl8852bu/default.nix b/pkgs/os-specific/linux/rtl8852bu/default.nix
> @@ -30,7 +30,9 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace ./Makefile \
>        --replace-fail /sbin/depmod \# \
> -      --replace-fail '$(MODDESTDIR)' "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/"
> +      --replace-fail '$(MODDESTDIR)' "$out/lib/modules/${kernel.modDirVersion}/kernel/net/wireless/" \
> +      --replace-fail 'cp -f $(MODULE_NAME).conf /etc/modprobe.d' "" \

IMO it would be more useful to copy this to the output, what do you think?

```suggestion
      --replace-fail 'cp -f $(MODULE_NAME).conf /etc/modprobe.d' "cp -f 8852bu.conf ${placeholder "out"}/etc/modprobe.d" \
```
