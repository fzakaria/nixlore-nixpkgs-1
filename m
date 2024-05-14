From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ssh-mitm:_3.0.2_=E2=86=92_4.1.1?=
Date: Tue, 14 May 2024 06:43:56 +0000
Message-ID: <308093.rc1599462812@nixpkgs.nixlore.dev>
In-Reply-To: <308093.patch.5ae544390a02@nixpkgs.nixlore.dev>
References: <308093@nixpkgs.nixlore.dev> <308093.patch.5ae544390a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308093#discussion_r1599462812
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ssh-mitm/default.nix b/pkgs/tools/security/ssh-mitm/default.nix
> @@ -1,55 +1,43 @@
> [...]
>      pytz
>      pyyaml
>      rich
> +    tkinter
>      setuptools
>      sshpubkeys
> -  ];
> +  ] ++ lib.optionals stdenv.darwin [ setuptools ];

This doesn't work, should probably be stdenv.isDarwin
