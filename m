From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xephem: init at 4.2.0
Date: Tue, 05 Nov 2024 14:50:09 +0000
Message-ID: <294622.rc1829492654@nixpkgs.nixlore.dev>
In-Reply-To: <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
References: <294622@nixpkgs.nixlore.dev> <294622.patch.96ed2deb2eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294622#discussion_r1829492654
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    cp -R fits $out/share/xephem/
> +    cp -R gallery $out/share/xephem/
> +    cp -R help $out/share/xephem/
> +    cp -R lo $out/share/xephem/
> +    mkdir $out/etc
> +    echo "XEphem.ShareDir: $out/share/xephem" > $out/etc/XEphem
> +    installManPage xephem.1
> +    install -Dm644 XEphem.png -t $out/share/icons

```suggestion
    install -Dm644 XEphem.png -t $out/share/icons
    runHook postInstall
```
