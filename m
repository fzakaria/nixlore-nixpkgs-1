From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: improve prepending and appending derivation arguments in bash code
Date: Mon, 25 Nov 2024 06:22:16 +0000
Message-ID: <357052.rc1855886379@nixpkgs.nixlore.dev>
In-Reply-To: <357052.rc1855883658@nixpkgs.nixlore.dev>
References: <357052@nixpkgs.nixlore.dev> <357052.rc1855883658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357052#discussion_r1855886379
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/marble.nix b/pkgs/applications/kde/marble.nix
> @@ -18,7 +18,7 @@ mkDerivation {
>      protobuf_21 qtscript qtsvg qtquickcontrols qtwebengine shared-mime-info krunner kparts
>      knewstuff gpsd
>    ];
> -  preConfigure = ''
> -    cmakeFlags+=" -DINCLUDE_INSTALL_DIR=''${!outputDev}/include"

`${!foo}` is the contents of the variable whose name is `$foo`. You know, [like PHP](https://www.php.net/manual/en/language.variables.variable.php).
