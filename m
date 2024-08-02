From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: ignore SUDO_USER
Date: Fri, 02 Aug 2024 11:31:22 +0000
Message-ID: <331741.r2215383955@nixpkgs.nixlore.dev>
In-Reply-To: <331741@nixpkgs.nixlore.dev>
References: <331741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331741#pullrequestreview-2215383955
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The current behavior, of using `SUDO_USER` to trigger remote activation with sudo, is confusing, and causes at least two bugs:
1. you have to `unset SUDO_USER` after `sudo nixos-enter` to properly rebuild your system
2. `sudo -u user` causes sudo switch to root, as pointed out by `yorickvP` in https://github.com/NixOS/nixpkgs/commit/ab10bac1b177832b5e6b883ba95bf35f87229267#r37483056

Reviewed-by: Rutherther <Rutherther@users.noreply.github.com>
