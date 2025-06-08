From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.detachhead.basedpyright: init at 1.29.2
Date: Sun, 08 Jun 2025 05:45:51 +0000
Message-ID: <413088.c2953583192@nixpkgs.nixlore.dev>
In-Reply-To: <413088@nixpkgs.nixlore.dev>
References: <413088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413088#issuecomment-2953583192
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand your point.

At the moment, there's no clear consensus on this. However, while working on the VSCode extension updater (https://github.com/NixOS/nixpkgs/pull/389585), @emaryn had to implement additional logic to ensure extensions defined in `default.nix` are updated correctly. In contrast, when extensions are defined in their own files, `nix-update` works out of the box without requiring extra parsing.

There’s an open issue tracking this here: https://github.com/NixOS/nixpkgs/issues/381230.

In my opinion, we should adopt the per-file approach. The VSCode ecosystem has an ever-growing number of extensions, and maintaining everything in a single file will eventually become unmanageable.

Take a look at the most recent [VSCode extension PRs](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aclosed+vscode-extensions+init) and you'll see that nearly all of them use separate files.

So yes, please do update the README. It’s a great idea, and it should reflect the current practice anyway.
