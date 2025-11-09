From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Sun, 09 Nov 2025 19:31:57 +0000
Message-ID: <415184.rc2508280023@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.6b27e449f90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2508280023
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail "/usr/include/GL" "${libGL.dev}/include/GL"
> +    substituteInPlace freedesktop/share/applications/snappy.desktop \
> +      --replace-fail "Exec=/usr/bin/env python3 -m snappy.app" "Exec=SnapPy"
> +  '';

```suggestion
  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
    substituteInPlace setup.py \
      --replace-fail "/usr/include/GL" "${libGL.dev}/include/GL"
    substituteInPlace freedesktop/share/applications/snappy.desktop \
      --replace-fail "Exec=/usr/bin/env python3 -m snappy.app" "Exec=SnapPy"
  '';
```
