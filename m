From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ccid: 1.5.2 -> 1.5.4
Date: Thu, 07 Dec 2023 18:03:32 +0000
Message-ID: <272682.rc1419412844@nixpkgs.nixlore.dev>
In-Reply-To: <272682.patch.6899899596af@nixpkgs.nixlore.dev>
References: <272682@nixpkgs.nixlore.dev> <272682.patch.6899899596af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272682#discussion_r1419412844
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ccid/default.nix b/pkgs/tools/security/ccid/default.nix
> @@ -1,34 +1,73 @@
> [...]
> -  preConfigure = ''
> -    configureFlagsArray+=("--enable-usbdropdir=$out/pcsc/drivers")
> -  '';
> +  configureFlags = [
> +    "--enable-twinserial"
> +    "--enable-serialconfdir=${placeholder "out"}/etc/reader.conf.d"
> +    "--enable-ccidtwindir=${placeholder "out"}/lib/pcsc/drivers/serial"
> +    "--enable-usbdropdir=${placeholder "out"}/lib/pcsc/drivers"

```suggestion
    "--enable-ccidtwindir=${placeholder "out"}/pcsc/drivers/serial"
    "--enable-usbdropdir=${placeholder "out"}/pcsc/drivers"
```

Required by the pcscd NixOS module to build the plugins env
