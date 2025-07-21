From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Mon, 21 Jul 2025 14:28:07 +0000
Message-ID: <423262.c3097020102@nixpkgs.nixlore.dev>
In-Reply-To: <423262@nixpkgs.nixlore.dev>
References: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-3097020102
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Non-declarative systemd services will break every time git's store path changes.
At that point it'd make more sense to just `git fetch` manually, and it will still take the same amount of data and storage space - I don't see the difference between calling `git fetch` manually vs calling `git maintenance start` manually. The benefit of `git maintenance` is that it can be run in the background, not manually.
