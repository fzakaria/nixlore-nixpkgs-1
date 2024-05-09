From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cups-idprt-{tspl, barcode, mt888, mt890, sp900}: init
Date: Thu, 09 May 2024 20:53:51 +0000
Message-ID: <308317.rc1595977374@nixpkgs.nixlore.dev>
In-Reply-To: <308317@nixpkgs.nixlore.dev>
References: <308317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308317#discussion_r1595977374
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-idprt/package.nix b/pkgs/by-name/cu/cups-idprt/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/share/cups/model
> +    mkdir -p $out/lib/cups/filter
> +    cp -r idprt_tspl_printer_linux_driver_v1.4.2/filter/${
> +      if stdenv.hostPlatform.system == "x86_64-linux" then "x64"
> +      else if stdenv.hostPlatform.system == "x86-linux" then "x86"
> +      else throw "Unsupported host platform. Must be either 64-bit or 32-bit x86"
> +    }/. $out/lib/cups/filter

not sure what maintainers would think about this, but personally, i would extract to a variable for readability
