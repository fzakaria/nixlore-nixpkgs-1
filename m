From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfaomp: init at 0.4.2
Date: Sun, 08 Jun 2025 17:52:42 +0000
Message-ID: <414760.rc2134785169@nixpkgs.nixlore.dev>
In-Reply-To: <414760.patch.6c0dee3d65c4@nixpkgs.nixlore.dev>
References: <414760@nixpkgs.nixlore.dev> <414760.patch.6c0dee3d65c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414760#discussion_r2134785169
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mf/mfaomp/package.nix b/pkgs/by-name/mf/mfaomp/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    qt6.qtwebengine
> +    qt6.qtsvg
> +    libvlc
> +  ];
> +
> +  cmakeFlags = [
> +    "-DQT_QMAKE_EXECUTABLE=${qt6.qtbase}/bin/qmake"
> +    "-DUSE_PREDOWNLOADED_LIBVLCPP=ON"

```suggestion
    (lib.cmakeBool "USE_PREDOWNLOADED_LIBVLCPP" true)
```
