From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: use `writableTmpDirAsHomeHook`
Date: Sun, 02 Feb 2025 16:13:35 +0000
Message-ID: <378110.rc1938526486@nixpkgs.nixlore.dev>
In-Reply-To: <378110.rc1938520746@nixpkgs.nixlore.dev>
References: <378110@nixpkgs.nixlore.dev> <378110.rc1938520746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378110#discussion_r1938526486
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

@GaetanLepage @drupol I am not sure what fix you mean, could you provide the related PR link?

To verify that it is broken, you can run `nix log 'github:nixos/nixpkgs?rev=8b564bb222b97252981b4c4fcd79659b4c8de40c#apx'` (or use the latest commit on master `75c8548d8118c31509b89ffd7df6c322b94017dd`) and you will see `panic: failed to create stacks directory: mkdir /homeless-shelter: permission denied` in the log.
