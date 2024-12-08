From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: assert when `label` and `device` are set simultaneously
Date: Sun, 08 Dec 2024 23:48:04 +0000
Message-ID: <362481.rc1875088784@nixpkgs.nixlore.dev>
In-Reply-To: <362481.patch.b6dbf6deed81@nixpkgs.nixlore.dev>
References: <362481@nixpkgs.nixlore.dev> <362481.patch.b6dbf6deed81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362481#discussion_r1875088784
X-GitHub-Login: ElvishJerricco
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

I'm pretty sure you need to add an `escape` call here to match the one in the `mkDefault` definition.
