From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: assert when `label` and `device` are set simultaneously
Date: Sun, 08 Dec 2024 23:52:34 +0000
Message-ID: <362481.rc1875096301@nixpkgs.nixlore.dev>
In-Reply-To: <362481.rc1875088784@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev> <362481.rc1875088784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481#discussion_r1875096301
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -354,7 +354,15 @@ in
>            options.
>          '';
>        }
> -    ];
> +    ] ++ lib.map (fs: {
> +      assertion = fs.label != null -> fs.device == "/dev/disk/by-label/${fs.label}";

You're right, done.
