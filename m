From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Wed, 10 Apr 2024 05:54:44 +0000
Message-ID: <303010.rc1558884656@nixpkgs.nixlore.dev>
In-Reply-To: <303010.patch.87798077cfdc@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev> <303010.patch.87798077cfdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#discussion_r1558884656
X-GitHub-Login: Aleksanaa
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

```suggestion
    [[ -n $OLD_GOPATH ]] && export GOPATH=$OLD_GOPATH
```

Or someone will have problem disabling `doCheck`.
