From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-primehack: 1.0.6a -> 1.0.7a
Date: Mon, 20 May 2024 20:09:32 +0000
Message-ID: <307984.rc1607222792@nixpkgs.nixlore.dev>
In-Reply-To: <307984.patch.88a101cffd9c@nixpkgs.nixlore.dev>
References: <307984@nixpkgs.nixlore.dev> <307984.patch.88a101cffd9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307984#discussion_r1607222792
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/primehack.nix b/pkgs/applications/emulators/dolphin-emu/primehack.nix
> @@ -1,138 +1,164 @@
> [...]
> -  '' + lib.optionalString stdenv.isDarwin ''
> -    substituteInPlace CMakeLists.txt --replace 'if(NOT APPLE)' 'if(true)'
> -    substituteInPlace CMakeLists.txt --replace 'if(LIBUSB_FOUND AND NOT APPLE)' 'if(LIBUSB_FOUND)'
> +  # Use nix-provided libraries instead of submodules
> +  postPatch = lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace "if(NOT APPLE)" "if(true)" \
> +      --replace "if(LIBUSB_FOUND AND NOT APPLE)" "if(LIBUSB_FOUND)"

```suggestion
      --replace-fail "if(NOT APPLE)" "if(true)" \
      --replace-fail "if(LIBUSB_FOUND AND NOT APPLE)" "if(LIBUSB_FOUND)"
```
