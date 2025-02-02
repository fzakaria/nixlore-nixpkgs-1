From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: use `writableTmpDirAsHomeHook`
Date: Sun, 02 Feb 2025 16:46:24 +0000
Message-ID: <378110.rc1938532573@nixpkgs.nixlore.dev>
In-Reply-To: <378110.rc1938520746@nixpkgs.nixlore.dev>
References: <378110@nixpkgs.nixlore.dev> <378110.rc1938520746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378110#discussion_r1938532573
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
> @@ -26,6 +27,10 @@ buildGoModule rec {
>      podman
>    ];
>  
> +  nativeCheckInputs = [
> +    writableTmpDirAsHomeHook
> +  ];

> `buildGoModule` doesn't do any trick on `nativeCheckInputs`

The tricky thing is that this pattern works for both python and rust packages but does not work for go packages.
