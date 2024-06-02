From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-brother-mfcl2800dw: init at 4.1.0-1
Date: Sun, 02 Jun 2024 15:04:20 +0000
Message-ID: <311949.rc1623468076@nixpkgs.nixlore.dev>
In-Reply-To: <311949.rc1623466864@nixpkgs.nixlore.dev>
References: <311949@nixpkgs.nixlore.dev> <311949.rc1623466864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311949#discussion_r1623468076
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-mfcl2800dw/package.nix b/pkgs/by-name/cu/cups-brother-mfcl2800dw/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +          "$out/opt/brother/Printers/MFCL2800DW/lpd/${stdenv.hostPlatform.linuxArch}/"* \
> +          "$out/opt/brother/Printers/MFCL2800DW/lpd/"
> +
> +        # Fix global references and replace auto discovery mechanism with hardcoded values
> +        substituteInPlace $out/opt/brother/Printers/MFCL2800DW/lpd/lpdfilter \
> +          --replace /opt "$out/opt" \
> +          --replace "my \$BR_PRT_PATH =" "my \$BR_PRT_PATH = \"$out/opt/brother/Printers/MFCL2800DW\"; #" \
> +          --replace "PRINTER =~" "PRINTER = \"MFCL2800DW\"; #"

Applied suggestion!
