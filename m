From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubedock: init at 0.14.1
Date: Sun, 19 Nov 2023 18:09:19 +0000
Message-ID: <268352.rc1398468978@nixpkgs.nixlore.dev>
In-Reply-To: <268352.rc1398443919@nixpkgs.nixlore.dev>
References: <268352@nixpkgs.nixlore.dev> <268352.rc1398443919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268352#discussion_r1398468978
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kubedock/default.nix b/pkgs/development/tools/kubedock/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-4X4v40c4J5SPwj53Zk+j+A9k0RkHGwqz128E+FnLr1c=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/joyrex2001/kubedock/internal/config.Build=${gitref}"

Ah I see. Unfortunately that doesn't work...
I see a few options here, none of them ideal:
1. Leave it as it is and forgo r-ryantm
2. Use `leaveDotGit` ([people say it has issues](https://discourse.nixos.org/t/keep-git-folder-in-when-fetching-a-git-repo/8590) though)
3. Leave `config.Build` undefined

Any other ideas? I'd go for option 3 here.
