From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fennel-ls: init at 0.1.0
Date: Thu, 18 Jan 2024 00:49:25 +0000
Message-ID: <281653.rc1456681293@nixpkgs.nixlore.dev>
In-Reply-To: <281653.r1828486917@nixpkgs.nixlore.dev>
References: <281653@nixpkgs.nixlore.dev> <281653.r1828486917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281653#discussion_r1456681293
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18329,6 +18329,8 @@ with pkgs;
>      inherit (darwin) ditto;
>    };
>  
> +  fennel-ls = callPackage ../development/tools/language-servers/fennel-ls { };

We are currently in the process of moving packages to [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name). Just recently, there was a PR which updates the checker so that you're not allowed to add new packages (with some exceptions) into non-by-name locations. Would you mind moving the package to `pkgs/by-name/fe/fennel-ls/package.nix`? You can remove this line afterwards.
