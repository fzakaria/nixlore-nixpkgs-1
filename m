From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-call: 0.9.0 -> 0.10.0
Date: Sat, 26 Apr 2025 22:36:34 +0000
Message-ID: <402024.c2832674753@nixpkgs.nixlore.dev>
In-Reply-To: <402024@nixpkgs.nixlore.dev>
References: <402024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402024#issuecomment-2832674753
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or... actually: `git rev-parse HEAD > git-revision.txt` [here](https://github.com/matrix-org/matrix-js-sdk/blob/develop/package.json#L13) (called from prepack)
It might be failing because of that, because git is missing in the build environment, or because the `.git` folder was deleted by the `nix-prefetch-git --builder`.
You can try building with --keep-failed and reading the `/tmp/nix-build-.../xfs-.../pack.log` to see why it failed.
