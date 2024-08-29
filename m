From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: fix darwin builds
Date: Thu, 29 Aug 2024 17:00:32 +0000
Message-ID: <337681.rc1736729154@nixpkgs.nixlore.dev>
In-Reply-To: <337681.patch.af241d460784@nixpkgs.nixlore.dev>
References: <337681@nixpkgs.nixlore.dev> <337681.patch.af241d460784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337681#discussion_r1736729154
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/raylib-python-cffi/default.nix b/pkgs/development/python-modules/raylib-python-cffi/default.nix
> @@ -9,9 +11,19 @@
> [...]
> +  inherit (darwin.apple_sdk.frameworks)
> +    OpenGL
> +    Cocoa
> +    IOKit
> +    CoreFoundation
> +    CoreVideo
> +    ;
> +in

The more common way to do this is to take each of these as arguments to the expression instead of `darwin` and then inherit them when calling this package similarly to here: https://github.com/mattpolzin/nixpkgs/blob/master//pkgs/top-level/python-packages.nix#L78..L80
