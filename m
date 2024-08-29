From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: fix darwin builds
Date: Thu, 29 Aug 2024 17:19:12 +0000
Message-ID: <337681.rc1736765200@nixpkgs.nixlore.dev>
In-Reply-To: <337681.rc1736729154@nixpkgs.nixlore.dev>
References: <337681@nixpkgs.nixlore.dev> <337681.rc1736729154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337681#discussion_r1736765200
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

Hmm, perhaps not `raylib` seeing as how that would actually make it harder to move `raylib` into `pkgs/by-name`. Now I am second guessing whether the pattern I suggested to you is being phased out; let me see if I can find some PRs or issues related to this.
