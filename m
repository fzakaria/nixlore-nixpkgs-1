From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glew: enable both EGL and GLX
Date: Sun, 11 Aug 2024 12:08:35 +0000
Message-ID: <333707.rc1712973136@nixpkgs.nixlore.dev>
In-Reply-To: <333707.patch.d025091b3509@nixpkgs.nixlore.dev>
References: <333707@nixpkgs.nixlore.dev> <333707.patch.d025091b3509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333707#discussion_r1712973136
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20401,11 +20398,6 @@ with pkgs;
>    glew110 = callPackage ../development/libraries/glew/1.10.nix {
>      inherit (darwin.apple_sdk.frameworks) AGL OpenGL;
>    };
> -  glew-egl = callPackage ../development/libraries/glew {
> -    inherit (darwin.apple_sdk.frameworks) OpenGL;
> -    enableEGL = true;
> -  };
> -

I'd start with a `warn` in `aliases.nix`
