From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uxsim: init at 1.1.1
Date: Sun, 12 May 2024 21:20:28 +0000
Message-ID: <305902.rc1597716821@nixpkgs.nixlore.dev>
In-Reply-To: <305902.rc1597711665@nixpkgs.nixlore.dev>
References: <305902@nixpkgs.nixlore.dev> <305902.rc1597711665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305902#discussion_r1597716821
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uxsim/add-qt-plugin-path-to-env.patch b/pkgs/development/python-modules/uxsim/add-qt-plugin-path-to-env.patch
> @@ -0,0 +1,24 @@
> [...]
> ++import os
> ++
> + from .analyzer import *
> ++from .utils import *
> ++from .uxsim import *
> ++
> ++# Only set our own plugin path if it's not already set
> ++if not os.getenv("QT_PLUGIN_PATH"):

hmm does it really make sense to go upstream in this case? idk its kind of convoluted

the patch sets env `QT_PLUGIN_PATH` to `$NIX_QT_PLUGIN_PATH` which is just a dummy string that only exists to get replaced in in the derivation with `substituteInPlace` with the real path

the way the patch currently works, if upstreamed, would just set `QT_PLUGIN_PATH` to a dummy string which I suppose wouldn't break anything but also probably isn't something I'd want to add to my own codebase

idk :zany_face:
