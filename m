From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabby-terminal: init at 1.0.207
Date: Thu, 16 May 2024 15:13:13 +0000
Message-ID: <303924.rc1603570873@nixpkgs.nixlore.dev>
In-Reply-To: <303924.patch.ac249b87aec0@nixpkgs.nixlore.dev>
References: <303924@nixpkgs.nixlore.dev> <303924.patch.ac249b87aec0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303924#discussion_r1603570873
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tabby-terminal/package.nix b/pkgs/by-name/ta/tabby-terminal/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    libsecret
> +    musl
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/{opt,bin}
> +    cp -r opt $out
> +    wrapProgram "$out/opt/Tabby/tabby" --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}} --no-sandbox" --set LD_LIBRARY_PATH=${lib.makeLibraryPath buildInputs}

```suggestion
    wrapProgram "$out/opt/Tabby/tabby" --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations}} --no-sandbox"
```

Don't prioritize LD_LIBRARY_PATH. Try using `autoPatchelfHook` instead. See https://nixos.org/manual/nixpkgs/unstable/#setup-hook-autopatchelfhook (You have to look carefully how `buildInputs` works in this case, and use some `runtimeDependencies` if that doesn't work)
