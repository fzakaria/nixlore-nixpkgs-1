From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 13:47:39 +0000
Message-ID: <350736.rc1815028568@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1814195904@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1814195904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1815028568
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
> @@ -0,0 +1,664 @@
> [...]
> +      libXrandr
> +      fontconfig
> +      jdk-bootstrap'
> +    ]
> +    ++ lib.optionals (!headless && enableGtk) [
> +      (if atLeast11 then gtk3 else gtk2)
> +      glib
> +    ];

Yeah, I will definitely try to clean this stuff up for 25.05. It will need adjusting for Darwin anyway.
