From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-gammarelay-applet: init at 0.1.4
Date: Sun, 22 Sep 2024 09:22:27 +0000
Message-ID: <343679.rc1770320841@nixpkgs.nixlore.dev>
In-Reply-To: <343679.patch.54bc6d21e504@nixpkgs.nixlore.dev>
References: <343679@nixpkgs.nixlore.dev> <343679.patch.54bc6d21e504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343679#discussion_r1770320841
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-gammarelay-applet/package.nix b/pkgs/by-name/wl/wl-gammarelay-applet/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +      --add-rpath ${
> +        lib.makeLibraryPath [
> +          wayland
> +          libxkbcommon
> +          fontconfig
> +        ]
> +      }
> +  '';

```suggestion
  runtimeDependencies = [
    wayland
    libxkbcommon
    fontconfig
  ];
```

Add `autoPatchelfHook` to `nativeBuildInputs`
