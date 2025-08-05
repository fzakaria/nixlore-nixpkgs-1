From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitfocus-companion: init at 4.3.4
Date: Tue, 05 Aug 2025 20:46:46 +0000
Message-ID: <418848.rc2255304294@nixpkgs.nixlore.dev>
In-Reply-To: <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
References: <418848@nixpkgs.nixlore.dev> <418848.patch.906bf1dfb571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418848#discussion_r2255304294
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    install -Dm644 assets/linux/50-companion-desktop.rules -t $out/etc/udev/rules.d/
> +
> +    mkdir -p $out/share/bitfocus-companion
> +    cp -r * $out/share/bitfocus-companion/
> +
> +    makeWrapper ${lib.getExe nodejs} $out/bin/bitfocus-companion \
> +      --add-flags $out/share/bitfocus-companion/dist/main.js \
> +      --set LD_LIBRARY_PATH "${libusb1}/lib" \

```suggestion
      --set LD_LIBRARY_PATH "${lib.makeLibraryPath [ libusb1 ]}" \
```
