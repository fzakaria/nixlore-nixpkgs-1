From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixieditor: init at 2.0.0.98-dev
Date: Sun, 22 Jun 2025 08:41:41 +0000
Message-ID: <396644.rc2160266792@nixpkgs.nixlore.dev>
In-Reply-To: <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
References: <396644@nixpkgs.nixlore.dev> <396644.patch.efdf5467e293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396644#discussion_r2160266792
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    mv ./usr/{lib,share} "$out"
> +    ln -s "$out/lib/pixieditor/LICENSE" "$out/bin/LICENSE"

```suggestion
```

I still think this line should be removed. Linking a "LICENSE" file into `/bin` just doesn't make any sense. I also tested removing this line and it appears to still open the license file just fine for me? Maybe it won't in a full system but just running the binary in the result seems fine.
