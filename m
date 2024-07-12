From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser(fix): use pip install
Date: Fri, 12 Jul 2024 18:32:57 +0000
Message-ID: <326464.rc1676325568@nixpkgs.nixlore.dev>
In-Reply-To: <326464.rc1676160159@nixpkgs.nixlore.dev>
References: <326464@nixpkgs.nixlore.dev> <326464.rc1676160159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326464#discussion_r1676325568
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -45,13 +45,15 @@ python3.pkgs.buildPythonApplication {
>      glib-networking
>    ];
>  
> +  propagatedBuildInputs = lib.optional stdenv.isLinux qtwayland;

because, irrc, it will fail if not. It has been quite some time but if I remember what I did correctly, I originally moved it from build inputs because the wayland backend wouldn't work. It's been there since before this PR, it is only standalone now because I moved all the python dependencies from here to `dependencies`

Unless something has changed or I'm misremembering, you should be able to quickly prove to yourself this is necessary by simply moving it to build inputs and watching it fail when you try to start it on a wayland compositor.
