From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig-cli-scanner: init at 1.13.2
Date: Tue, 06 Aug 2024 16:12:21 +0000
Message-ID: <332501.rc1705801736@nixpkgs.nixlore.dev>
In-Reply-To: <332501.rc1704979370@nixpkgs.nixlore.dev>
References: <332501@nixpkgs.nixlore.dev> <332501.rc1704979370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332501#discussion_r1705801736
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysdig-cli-scanner/update.sh b/pkgs/by-name/sy/sysdig-cli-scanner/update.sh
> @@ -0,0 +1,51 @@
> +#! /usr/bin/env nix-shell
> +#! nix-shell -i bash -p bash curl coreutils-full jq

@tembleking, I'm not too familiar with the resources that update scripts take, so I have no authority on this. That said, I'd go for the smallest possible packages, especially as `coreutils` is used in ~30 update scripts, but `coreutils-full` isn't; at least as far as my quick test shows:

```sh
nix run nixpkgs#silver-searcher -- -0g update.sh | xargs -0 -n1 sed -n 2p | nix run nixpkgs#silver-searcher -- coreutils | nl
     1  #!nix-shell -I nixpkgs=./. -i bash -p jq curl common-updater-scripts nix coreutils
     2  #! nix-shell -i bash -p gnugrep gnused coreutils curl wget jq nix-update prefetch-npm-deps nodejs
     3  #!nix-shell -i bash -p curl jq coreutils common-updater-scripts
# output truncated for demonstration purposes…
```
