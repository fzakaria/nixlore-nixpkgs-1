From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xen: support aarch64-linux
Date: Sun, 29 Sep 2024 03:03:24 +0000
Message-ID: <345217.rc1779893708@nixpkgs.nixlore.dev>
In-Reply-To: <345217.patch.b6459212c91e@nixpkgs.nixlore.dev>
References: <345217@nixpkgs.nixlore.dev> <345217.patch.b6459212c91e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345217#discussion_r1779893708
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -717,8 +721,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>          mainProgram = "xl";
>  
> -        # Evaluates to x86_64-linux.
> -        platforms = lib.lists.intersectLists lib.platforms.linux lib.platforms.x86_64;
> +        # Evaluates to [x86_64-linux aarch64-linux].

```suggestion
        # Evaluates to [ "x86_64-linux" "aarch64-linux" ].
```
`nixfmt-rfc-style` won't pick up the comment.
