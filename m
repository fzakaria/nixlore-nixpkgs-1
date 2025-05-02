From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skyemu: init at 3.0.0
Date: Fri, 02 May 2025 15:08:46 +0000
Message-ID: <397942.rc2071754788@nixpkgs.nixlore.dev>
In-Reply-To: <397942.patch.43e519b0e0f4@nixpkgs.nixlore.dev>
References: <397942@nixpkgs.nixlore.dev> <397942.patch.43e519b0e0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397942#discussion_r2071754788
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    "-DUSE_SYSTEM_OPENSSL=ON"
> +    "-DUSE_SYSTEM_SDL2=ON"
> +    "-DENABLE_RETRO_ACHIEVEMENTS=ON"
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace 'set(CMAKE_OSX_ARCHITECTURES' '#set(CMAKE_OSX_ARCHITECTURES'

```suggestion
      --replace-fail 'set(CMAKE_OSX_ARCHITECTURES' '#set(CMAKE_OSX_ARCHITECTURES'
```
