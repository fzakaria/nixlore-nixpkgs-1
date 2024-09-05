From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine-discord-ipc-bridge: init at unstable-2023-08-09
Date: Thu, 05 Sep 2024 17:49:38 +0000
Message-ID: <314298.rc1745944252@nixpkgs.nixlore.dev>
In-Reply-To: <314298.patch.22beb958eff3@nixpkgs.nixlore.dev>
References: <314298@nixpkgs.nixlore.dev> <314298.patch.22beb958eff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314298#discussion_r1745944252
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix b/pkgs/by-name/wi/wine-discord-ipc-bridge/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  postPatch = ''
> +    patchShebangs winediscordipcbridge-steam.sh
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp winediscordipcbridge.exe $out/bin
> +    cp winediscordipcbridge-steam.sh $out/bin

```suggestion
    cp winediscordipcbridge-steam.sh $out/bin
    runHook postInstall
```
