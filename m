From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macskk: init at 1.4.1
Date: Sun, 12 Jan 2025 02:21:02 +0000
Message-ID: <355636.rc1912348763@nixpkgs.nixlore.dev>
In-Reply-To: <355636.patch.807dd189263c@nixpkgs.nixlore.dev>
References: <355636@nixpkgs.nixlore.dev> <355636.patch.807dd189263c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355636#discussion_r1912348763
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macskk/package.nix b/pkgs/by-name/ma/macskk/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out"/Library/{Containers,Input\ Methods}
> +    cp -a "Library/Input Methods/macSKK.app" "$out/Library/Input Methods/"
> +    cp -a "Library/Containers/net.mtgto.inputmethod.macSKK" "$out/Library/Containers/"

```suggestion
    cp -a "Library/Containers/net.mtgto.inputmethod.macSKK" "$out/Library/Containers/"
    ln -s `$out/Library/Inputs` Methods/macSKK.app/Contents/MacOS/macSKK" "$out/bin/macSKK"
```
We could link the binary to `$out/bin` and add `meta.mainProgram = "macSKK"`.
