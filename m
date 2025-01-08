From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] thorium: init at 126.0.6478.231
Date: Wed, 08 Jan 2025 11:05:14 +0000
Message-ID: <366956.rc1907010235@nixpkgs.nixlore.dev>
In-Reply-To: <366956.patch.65a9113bfea1@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev> <366956.patch.65a9113bfea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956#discussion_r1907010235
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium/package.nix b/pkgs/by-name/th/thorium/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    runHook postUnpack
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/Applications
> +    cp -r ./Thorium.app $out/Applications
> +    runHook postInstall

This creates a relative symbolic link "$out/bin/thorium" pointing to "../Applications/Thorium.app/Contents/MacOS/Thorium". The use of `-r` and the absolute target path is for readability.

```suggestion
    mkdir -p "$out/bin"
    ln -sr "$out/Applications/Thorium.app/Contents/MacOS/Thorium" "$out/bin/thorium"
    runHook postInstall
```

Now, it would be a great idea to specify the `meta.mainProgram = "thorium";`.
