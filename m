From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] printrun: add missing platformdirs dependency
Date: Thu, 29 May 2025 18:24:54 +0000
Message-ID: <411882.rc2114515420@nixpkgs.nixlore.dev>
In-Reply-To: <411882.patch.1f1123878fec@nixpkgs.nixlore.dev>
References: <411882@nixpkgs.nixlore.dev> <411882.patch.1f1123878fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411882#discussion_r2114515420
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/printrun/package.nix b/pkgs/by-name/pr/printrun/package.nix
> @@ -17,42 +19,36 @@ python3Packages.buildPythonApplication rec {
> [...]
>    # pyglet.canvas.xlib.NoSuchDisplayException: Cannot connect to "None"
>    doCheck = false;
>  
> -  setupPyBuildFlags = [ "-i" ];
> -
>    postInstall = ''
>      for f in $out/share/applications/*.desktop; do
>        sed -i -e "s|/usr/|$out/|g" "$f"

Use `substituteInPlace`.
