From: "snpschaaf" <snpschaaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dediprog-sf100: init at 1.14.20.x
Date: Mon, 03 Jun 2024 12:24:22 +0000
Message-ID: <316718.rc1624358129@nixpkgs.nixlore.dev>
In-Reply-To: <316718.patch.461c58470793@nixpkgs.nixlore.dev>
References: <316718@nixpkgs.nixlore.dev> <316718.patch.461c58470793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316718#discussion_r1624358129
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dediprog-sf100/package.nix b/pkgs/by-name/de/dediprog-sf100/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/DediProg
> +    install -Dm0755 ./dpcmd -t $out/bin
> +    install -Dm0644 ./ChipInfoDb.dedicfg -t $out/share/DediProg/ChipInfoDb.dedicfg

If you create some udev rules we could add it as well. For example:
```nix
udevRules = pkgs.writeText "dediprog.rules" 
    ''
       ACTION=="add", SUBSYSTEM=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="dada", MODE="660", GROUP="plugdev"
    '';
```

Afterwards adding it to the nativeBuildInputs and copy it over in install phase:

```suggestion
    install -Dm0644 ./ChipInfoDb.dedicfg -t $out/share/DediProg/ChipInfoDb.dedicfg
    install -Dm644 ${udevRules}/dediprog.rules $out/lib/udev/rules.d/60-dediprog.rules
```

Maybe this is nice if someone want to use the NixOS option `services.udev.packages`.

Internally we currently use a custom NixOS module for this udev rule.  

@sylv-io do you have some opinion?
