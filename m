From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uxsim: init at 1.1.1
Date: Sun, 12 May 2024 21:11:34 +0000
Message-ID: <305902.rc1597715374@nixpkgs.nixlore.dev>
In-Reply-To: <305902.rc1597711665@nixpkgs.nixlore.dev>
References: <305902@nixpkgs.nixlore.dev> <305902.rc1597711665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305902#discussion_r1597715374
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

@kirillrdy i was very unsure of what the preferred method might be here since it is a module. i don't particularly like the way i've done it here but it does work. i would be happy if you or anyone else has a better suggestion :slightly_smiling_face:
