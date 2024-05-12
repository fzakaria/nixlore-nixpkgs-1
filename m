From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vevor-cups: init at 1.0.2
Date: Sun, 12 May 2024 22:49:29 +0000
Message-ID: <310274.rc1597729214@nixpkgs.nixlore.dev>
In-Reply-To: <310274.patch.1694a9f19d89@nixpkgs.nixlore.dev>
References: <310274@nixpkgs.nixlore.dev> <310274.patch.1694a9f19d89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310274#discussion_r1597729214
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vevor-cups/package.nix b/pkgs/by-name/ve/vevor-cups/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp -rf Vevor_Driver_Ubuntu/VevorPrinter/Filter/rastertolabel $out/lib/cups/filter/VevorPrinter/Filter
> +    mkdir -p $out/lib/cups/filter/VevorPrinter300/Filter
> +    cp -rf Vevor_Driver_Ubuntu/VevorPrinter300/Filter/rastertolabel $out/lib/cups/filter/VevorPrinter300/Filter
> +
> +    mkdir -p $out/share/cups/model
> +    cp Vevor_Driver_Ubuntu/VevorPrinter/PPDs/Vevor_Label_Printer.ppd $out/share/cups/model
> +    cp Vevor_Driver_Ubuntu/VevorPrinter300/PPDs/Vevor_Label_Printer300.ppd $out/share/cups/model
> +  '';

Add `runHook preUnpack`, `runHookPostUnpack` and so on.
