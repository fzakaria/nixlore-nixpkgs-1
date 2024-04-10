From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Wed, 10 Apr 2024 15:11:51 +0000
Message-ID: <303010.rc1559632345@nixpkgs.nixlore.dev>
In-Reply-To: <303010.rc1558884656@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev> <303010.rc1558884656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#discussion_r1559632345
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    export HOME=$(mktemp -d)
> +    export GOPATH=$(mktemp -d)
> +    cd $HOME
> +  '';
> +
> +  preInstall = ''
> +    cd $OLD_DIR
> +    export GOPATH=$OLD_GOPATH

Good catch. I've removed the redefining of GOPATH, but I've used a similar paradigm for the `cd` command above it for the same reason. In my local tests disabling checks caused an error like you said.
