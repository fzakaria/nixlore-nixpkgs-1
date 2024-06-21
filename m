From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-mac: init at 2.24.11.85
Date: Fri, 21 Jun 2024 10:24:01 +0000
Message-ID: <321464.rc1648768532@nixpkgs.nixlore.dev>
In-Reply-To: <321464.r2132329040@nixpkgs.nixlore.dev>
References: <321464@nixpkgs.nixlore.dev> <321464.r2132329040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321464#discussion_r1648768532
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/whatsapp/default.nix b/pkgs/os-specific/darwin/whatsapp/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +    mkdir -p $out/{Applications,bin}
> +    cp -r ../WhatsApp.app $out/Applications
> +
> +    makeWrapper $out/Applications/WhatsApp.app/Contents/MacOS/WhatsApp $out/bin/WhatsApp
> +
> +    runHook postInstall
> +  '';

```suggestion
  sourceRoot = ".";

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/Applications"
    cp -r *.app "$out/Applications"

    runHook postInstall
  '';

  passthru.updateScript = lib.getExe (writeShellApplication {
    name = "whatsapp-update-script";
    runtimeInputs = [
      curl
      xmlstarlet
      common-updater-scripts
    ];
    text = ''
      url=$(curl --silent "https://web.whatsapp.com/desktop/mac_native/updates/?branch=relbranch&configuration=Release")
      version=$(echo "$url" | xmlstarlet sel -t -v "substring-before(substring-after(//enclosure/@url, 'version='), '&')")
      update-source-version whatsapp "$version" --file=./pkgs/os-specific/darwin/whatsapp/default.nix
    '';
  });
```
