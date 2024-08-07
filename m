From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: Use native DNS resolver
Date: Wed, 07 Aug 2024 00:44:49 +0000
Message-ID: <329114.rc1706249235@nixpkgs.nixlore.dev>
In-Reply-To: <329114.rc1705157449@nixpkgs.nixlore.dev>
References: <329114@nixpkgs.nixlore.dev> <329114.rc1705157449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329114#discussion_r1706249235
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k9s/default.nix b/pkgs/applications/networking/cluster/k9s/default.nix
> @@ -19,7 +19,7 @@ buildGoModule rec {
>      "-X github.com/derailed/k9s/cmd.date=1970-01-01T00:00:00Z"
>    ];
>  
> -  tags = [ "netgo" ];
> +  tags = [ "netcgo" ];

Honestly, my memory is fuzzy, sorry, so I can't point out the exact issue, just that I remember to basically do not use CGO. After searching at the tracker, it seems that there is a case for a few contexts, like OP and something for LDAP users (like https://github.com/derailed/k9s/issues/1895).

Will approve the PR, if something goes south, we revert it or add an if to the Darwin.
