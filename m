From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xorg.*: update, add update script
Date: Sat, 20 Apr 2024 01:06:44 +0000
Message-ID: <293704.rc1573096481@nixpkgs.nixlore.dev>
In-Reply-To: <293704.patch.242a3a2f3070@nixpkgs.nixlore.dev>
References: <293704@nixpkgs.nixlore.dev> <293704.patch.242a3a2f3070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293704#discussion_r1573096481
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/update.py b/pkgs/servers/x11/xorg/update.py
> @@ -0,0 +1,116 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell --pure --keep NIX_PATH -i python3 -p nix git python3Packages.packaging python3Packages.beautifulsoup4 python3Packages.requests

nitpick
```suggestion
#!nix-shell --pure --keep NIX_PATH -i python3 -p nix git "python3.withPackages (ps: [ ps. packaging ps.beautifulsoup4 ps.requests ])"
```
