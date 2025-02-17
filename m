From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-brother-dcp1610wlpr: init at 3.0.1-1
Date: Mon, 17 Feb 2025 14:01:43 +0000
Message-ID: <378091.rc1958291456@nixpkgs.nixlore.dev>
In-Reply-To: <378091.patch.c95bddf8dca0@nixpkgs.nixlore.dev>
References: <378091@nixpkgs.nixlore.dev> <378091.patch.c95bddf8dca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378091#discussion_r1958291456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcp1610wlpr/package.nix b/pkgs/by-name/cu/cups-brother-dcp1610wlpr/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    substituteInPlace $out/opt/brother/Printers/DCP1610W/lpd/filter_DCP1610W \
> +      --replace-fail /opt "$out/opt"
> +
> +    sed -i '/GHOST_SCRIPT=/c\GHOST_SCRIPT=gs' $out/opt/brother/Printers/DCP1610W/lpd/psconvert2
> +
> +    patchelf --set-interpreter ${pkgsi686Linux.glibc.out}/lib/ld-linux.so.2 $out/opt/brother/Printers/DCP1610W/lpd/brprintconflsr3
> +    patchelf --set-interpreter ${pkgsi686Linux.glibc.out}/lib/ld-linux.so.2 $out/opt/brother/Printers/DCP1610W/lpd/rawtobr3
> +    patchelf --set-interpreter ${pkgsi686Linux.glibc.out}/lib/ld-linux.so.2 $out/opt/brother/Printers/DCP1610W/inf/braddprinter

```suggestion
    for file in $out/opt/brother/Printers/DCP1610W/{lpd/{brprintconflsr3,rawtobr3},inf/braddprinter
}
      patchelf --set-interpreter ${pkgsi686Linux.glibc.out}/lib/ld-linux.so.2 $file
    done
```
