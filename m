From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform: improve composability when the other builder defines a phase
Date: Sat, 17 Aug 2024 12:07:58 +0000
Message-ID: <334476.rc1720767169@nixpkgs.nixlore.dev>
In-Reply-To: <334476.rc1717810548@nixpkgs.nixlore.dev>
References: <334476@nixpkgs.nixlore.dev> <334476.rc1717810548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334476#discussion_r1720767169
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix

One problem I see is that the current design of builders does not allow us to move phases.  An example is that elisp packages with a Rust module want to do the elisp buildPhase after the Rust buildPhase and installPhase.
