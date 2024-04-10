From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Wed, 10 Apr 2024 14:45:04 +0000
Message-ID: <303010.rc1559581321@nixpkgs.nixlore.dev>
In-Reply-To: <303010.rc1558884298@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev> <303010.rc1558884298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#discussion_r1559581321
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  preCheck = ''
> +    OLD_DIR=$PWD
> +    OLD_GOPATH=$GOPATH
> +    export HOME=$(mktemp -d)

Actually, `go test` writes to both HOME and PWD and fails with permissions errors without this step. The build step works fine. However, the rewriting of `GOPATH` is more than necessary. I'll remove it.
