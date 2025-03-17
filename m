From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: fix the install script
Date: Mon, 17 Mar 2025 13:36:13 +0000
Message-ID: <389899.c2729539719@nixpkgs.nixlore.dev>
In-Reply-To: <389899@nixpkgs.nixlore.dev>
References: <389899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389899#issuecomment-2729539719
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Preliminary tests in a python repl suggest that the change _should_ work, but actually testing it for real would either mean trying to apply the patch to nixpkgs-unstable, or building 2409 separate paths without a binary cache, so it'll be a bit longer before I can actually give a definitive result.

I usually test module PRs like this. https://github.com/JohnRTitor/nix-conf/commit/b6c504ab5ad36af2e4e0191fa4ca9fa67e04efa4

- Add flake input for the nixpkgs with this PR "merged"
- Disable the "current nixpkgs" limine module by path
- Enable the "pr nixpkgs" limine module by path

(though not sure if this will work in this case, since we are not modifying a .nix file, but a helper py)

OR

A straightforward way would be to create a branch on your forked Nixpkgs repo based on the current nixos-unstable branch and then cherry-pick this PR's commit there. Guaranteed to work.
