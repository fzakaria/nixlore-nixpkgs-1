From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-tasks: init at 0-unstable-2024-04-30
Date: Sun, 21 Apr 2024 21:45:03 +0000
Message-ID: <305008.rc1573927109@nixpkgs.nixlore.dev>
In-Reply-To: <305008.rc1571002180@nixpkgs.nixlore.dev>
References: <305008@nixpkgs.nixlore.dev> <305008.rc1571002180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305008#discussion_r1573927109
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-tasks/package.nix b/pkgs/by-name/co/cosmic-tasks/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    darwin.apple_sdk.frameworks.Metal
> +    darwin.apple_sdk.frameworks.QuartzCore
> +    darwin.apple_sdk.frameworks.Security
> +  ] ++ lib.optionals stdenv.isLinux [
> +    wayland
> +  ];
> +
> +  postFixup = ''

It shouldn't be needed, if it does then it's possibly an upstream bug. It's actually bad practice to wrap your program to add dependencies.
