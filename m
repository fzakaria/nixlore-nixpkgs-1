From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform: improve composability when the other builder defines a phase
Date: Sat, 17 Aug 2024 13:07:27 +0000
Message-ID: <334476.rc1720774425@nixpkgs.nixlore.dev>
In-Reply-To: <334476.rc1717810548@nixpkgs.nixlore.dev>
References: <334476@nixpkgs.nixlore.dev> <334476.rc1717810548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334476#discussion_r1720774425
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/lspce/package.nix

This is too subjective and strongly tied to a very particular perception I have.

If I was in a more  barebones, Slackware-like distro, I would just manually install the dependencies (Rust compiler, Emacs, libs etc.) and write a shell script that executes a sequence of commands in the pristine, upstream source code.

I would design such a build script in a pipeline fashion. 
A rough and not very accurate sketch would be something like this:

1. split the pristine source code in a Rust-only part and an Emacs-only part
2. run the Rust compiler pipeline to transform the Rust part in object code
   - or, more accurately, something suitable be processed by the future Emacs pipeline
3. merge the object code with the Emacs code
4. run the Emacs pipeline to transform this Emacs+object-code to a final Elisp package

On the other hand, when I look to your solution above, it is something similar to having two pipelines, one made for Emacs and other for Rust, disassemble both and amending specific parts of each so that they look externally similar to a Emacs pipeline.

Indeed, stretching the analogy a little bit, you are effectively debasing and polishing the pipes from the Rust pipeline so that they can be more easily amended to other pipes.
