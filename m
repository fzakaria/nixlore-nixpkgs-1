From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yubico-piv-tool: add meta.pkgConfigModules, passthru.tests.pkg-config
Date: Mon, 06 May 2024 15:27:59 +0000
Message-ID: <304303.rc1591177804@nixpkgs.nixlore.dev>
In-Reply-To: <304303.patch.ecb29e46676b@nixpkgs.nixlore.dev>
References: <304303@nixpkgs.nixlore.dev> <304303.patch.ecb29e46676b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304303#discussion_r1591177804
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yubico-piv-tool/default.nix b/pkgs/tools/misc/yubico-piv-tool/default.nix
> @@ -41,32 +41,37 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-DCMAKE_INSTALL_MANDIR=share/man"
> -    "-DCMAKE_INSTALL_LIBDIR=lib"
> +    (lib.cmakeBool "GENERATE_MAN_PAGES" true)
> +    (lib.cmakeFeature "BACKEND" (if withApplePCSC then "macscard" else "pcsc"))
> +    (lib.cmakeFeature "CMAKE_INSTALL_BINDIR" "${placeholder "out"}/bin")
> +    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "${placeholder "out"}/include")
> +    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "${placeholder "out"}/lib")
> +    (lib.cmakeFeature "CMAKE_INSTALL_MANDIR" "${placeholder "out"}/man")

```suggestion
    (lib.cmakeFeature "CMAKE_INSTALL_MANDIR" "${placeholder "out"}/share/man")
```

Also why is `placeholder "out"` added here?
