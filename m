From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-brother-dcp1610wlpr: init at 3.0.1-1
Date: Thu, 30 Jan 2025 19:39:30 +0000
Message-ID: <378091.rc1936183282@nixpkgs.nixlore.dev>
In-Reply-To: <378091.patch.c95bddf8dca0@nixpkgs.nixlore.dev>
References: <378091@nixpkgs.nixlore.dev> <378091.patch.c95bddf8dca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378091#discussion_r1936183282
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcp1610wlpr/package.nix b/pkgs/by-name/cu/cups-brother-dcp1610wlpr/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    ln -s $out/opt/brother/Printers/DCP1610W/cupswrapper/brcupsconfig4 $out/lib/cups/filter/brcupsconfig4
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    substituteInPlace $out/opt/brother/Printers/DCP1610W/lpd/filter_DCP1610W \
> +      --replace /opt "$out/opt"

`--replace` is deprecated in favor of `--replace-fail`, `--replace-warn` or `--replace-quiet`
