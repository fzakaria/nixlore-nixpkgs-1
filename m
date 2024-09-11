From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gepetto-viewer: init at 5.1.0
Date: Wed, 11 Sep 2024 15:55:36 +0000
Message-ID: <324018.rc1755051308@nixpkgs.nixlore.dev>
In-Reply-To: <324018.rc1752178725@nixpkgs.nixlore.dev>
References: <324018@nixpkgs.nixlore.dev> <324018.rc1752178725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324018#discussion_r1755051308
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gepetto-viewer/default.nix b/pkgs/development/python-modules/gepetto-viewer/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    osgqt
> +    qgv
> +  ];
> +
> +  doCheck = true;
> +
> +  # wrapQtAppsHook uses isMachO, which fails to detect binaries without this
> +  # ref. https://github.com/NixOS/nixpkgs/pull/138334

which itself ref https://github.com/NixOS/nixpkgs/pull/133808 OP:
> But it needs LC_ALL=C in order to work, otherwise read -n 4 would not read 4 bytes, and I am not sure why. I couldn't find information about what stdenv does regarding locale.
