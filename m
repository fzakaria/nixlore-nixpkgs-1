From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brother-dcpl2550dw: init at 4.0.0-1
Date: Sun, 21 Jul 2024 19:35:46 +0000
Message-ID: <321125.rc1685800153@nixpkgs.nixlore.dev>
In-Reply-To: <321125.patch.0d09968cd69f@nixpkgs.nixlore.dev>
References: <321125@nixpkgs.nixlore.dev> <321125.patch.0d09968cd69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321125#discussion_r1685800153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brother-dcpl2550dw/package.nix b/pkgs/by-name/br/brother-dcpl2550dw/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +    # Fix global references and replace auto discovery mechanism with hardcoded values
> +    substituteInPlace $out/opt/brother/Printers/DCPL2550DW/lpd/lpdfilter \
> +      --replace-quiet "my \$BR_PRT_PATH =" "my \$BR_PRT_PATH = \"$out/opt/brother/Printers/DCPL2550DW\"; #" \
> +      --replace-quiet "PRINTER =~" "PRINTER = \"DCPL2550DW\"; #"
> +    substituteInPlace $out/opt/brother/Printers/DCPL2550DW/cupswrapper/lpdwrapper \
> +      --replace-quiet "my \$basedir = C" "my \$basedir = \"$out/opt/brother/Printers/DCPL2550DW\" ; #" \
> +      --replace-quiet "PRINTER =~" "PRINTER = \"DCPL2550DW\"; #"

```suggestion
      --replace-fail "my \$BR_PRT_PATH =" "my \$BR_PRT_PATH = \"$out/opt/brother/Printers/DCPL2550DW\"; #" \
      --replace-fail "PRINTER =~" "PRINTER = \"DCPL2550DW\"; #"
    substituteInPlace $out/opt/brother/Printers/DCPL2550DW/cupswrapper/lpdwrapper \
      --replace-fail "my \$basedir = C" "my \$basedir = \"$out/opt/brother/Printers/DCPL2550DW\" ; #" \
      --replace-fail "PRINTER =~" "PRINTER = \"DCPL2550DW\"; #"
```
we want to notice if this no longer matches for whatever reason
