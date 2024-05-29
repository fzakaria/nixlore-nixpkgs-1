From: "inexcode" <inexcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-brother-dcpt310: init at 1.0.1
Date: Wed, 29 May 2024 15:49:26 +0000
Message-ID: <309096.rc1619124189@nixpkgs.nixlore.dev>
In-Reply-To: <309096.rc1607335994@nixpkgs.nixlore.dev>
References: <309096@nixpkgs.nixlore.dev> <309096.rc1607335994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309096#discussion_r1619124189
X-GitHub-Login: inexcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cups-brother-dcpt310/package.nix b/pkgs/by-name/cu/cups-brother-dcpt310/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +    rm "$out/opt/brother/Printers/dcpt310/cupswrapper/cupswrapperdcpt310"
> +
> +    mkdir -p "$out/lib/cups/filter" "$out/share/cups/model"
> +
> +    ln -s "$out/opt/brother/Printers/dcpt310/cupswrapper/brother_lpdwrapper_dcpt310" \
> +      "$out/lib/cups/filter/brother_lpdwrapper_dcpt310"
> +    ln -s "$out/opt/brother/Printers/dcpt310/cupswrapper/brother_dcpt310_printer_en.ppd" \
> +      "$out/share/cups/model/brother_dcpt310_printer_en.ppd"

Do you mean it should be this instead?

```nix
    ln -s "../../../opt/brother/Printers/dcpt310/cupswrapper/brother_lpdwrapper_dcpt310" \
      "$out/lib/cups/filter/brother_lpdwrapper_dcpt310"
```

I'm new into writing Nix derivations, and not sure how the relative paths are used in this context.
