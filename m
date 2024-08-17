From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform: improve composability when the other builder defines a phase
Date: Sat, 17 Aug 2024 14:35:59 +0000
Message-ID: <334476.rc1720785533@nixpkgs.nixlore.dev>
In-Reply-To: <334476.rc1717810548@nixpkgs.nixlore.dev>
References: <334476@nixpkgs.nixlore.dev> <334476.rc1717810548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334476#discussion_r1720785533
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix

> you are effectively debasing and polishing the pipes from the Rust pipeline so that they can be more easily amended to other pipes

Yes, this is exactly what I am doing here, following the line of [work][1] making the Rust builder use setup hooks by @ danieldk.  We share the same motivation: https://github.com/NixOS/nixpkgs/issues/112438.

I would say this is a way to make builders composable with minimal changes.

[1]: https://github.com/NixOS/nixpkgs/pull/112500
