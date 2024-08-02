From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Fri, 02 Aug 2024 07:53:13 +0000
Message-ID: <303010.rc1701449459@nixpkgs.nixlore.dev>
In-Reply-To: <303010.patch.87798077cfdc@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev> <303010.patch.87798077cfdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#discussion_r1701449459
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    libGL
> +    libX11
> +    libXcursor
> +    libXinerama
> +    libXi
> +    libXrandr
> +    libXxf86vm
> +  ] ++ (lib.optionals stdenv.isDarwin [ Carbon ]);

Note that I only tested on `aarch64-darwin` where `apple_sdk` defaults to `apple_sdk_11_0`, which is not the case for `x86_64-darwin`, if the ofborg builds fail on `x86_64-darwin` but pass on `aarch64-darwin` explicitly specifying `apple_sdk_11_0` might be needed:
```suggestion
  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks [
    Carbon
    Cocoa
    Kernel
    UserNotifications
  ]);
```
