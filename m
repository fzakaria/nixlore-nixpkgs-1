From: "Kamillaova" <Kamillaova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] containerd: 1.7.23 -> 2.0.0
Date: Sun, 17 Nov 2024 21:57:58 +0000
Message-ID: <356618.rc1845662732@nixpkgs.nixlore.dev>
In-Reply-To: <356618.patch.711aab6d45fc@nixpkgs.nixlore.dev>
References: <356618@nixpkgs.nixlore.dev> <356618.patch.711aab6d45fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356618#discussion_r1845662732
X-GitHub-Login: Kamillaova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/containerd/package.nix b/pkgs/by-name/co/containerd/package.nix
> @@ -1,56 +1,82 @@
> [...]
> -    installShellCompletion --bash contrib/autocomplete/ctr
> -    installShellCompletion --zsh --name _ctr contrib/autocomplete/zsh_autocomplete
> -    runHook postInstall
> +  installTargets = "install install-doc install-man";
> +
> +  postConfigure = ''
> +    export GOCACHE=$TMPDIR/go-cache
> +    export GOPATH="$TMPDIR/go"

I'm not 100% sure that `GOPATH` is needed here, but

I think this might be useful:
```nix
disallowedReferences = [ go ];
inherit (go) GOOS GOARCH;
```
