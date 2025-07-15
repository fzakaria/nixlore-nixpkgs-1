From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Tue, 15 Jul 2025 16:38:31 +0000
Message-ID: <425068.rc2207998756@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2205327324@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2205327324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2207998756
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix

The one in `ci/default.nix` seems fine, but the others are intentional:
- `check-nix-code-blocks` is used in CI to ensure the codebase is formatted with the right version, so it's still using the older pinned CI Nixpkgs. If this is changed, the check fails
- The others are documentation, which should stay at `nixfmt-rfc-style` for now, because not everybody has a `nixfmt` that points to the rfc style version, older versions still point to the classic one.
