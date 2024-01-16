From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: use absolute paths instead of "portable" strategy
Date: Tue, 16 Jan 2024 13:53:13 +0000
Message-ID: <281217.c1893786587@nixpkgs.nixlore.dev>
In-Reply-To: <281217@nixpkgs.nixlore.dev>
References: <281217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281217#issuecomment-1893786587
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW. I've just finished a full exam with AMC from this PR and everything worked as I'm used to. I used NixOS for that.

I also did more testing on non-NixOS systems. Without this change, AMC does not run at all. With this PR, it runs (shows GUI). Unfortunately, some operations such as generation of PDFs with questions require AMC to be in $PATH. So running AMC via e.g. `nix run github:wentasah/nixpkgs/amc-fix-lib#auto-multiple-choice` is not sufficient. One needs to install AMC with `nix profile install` or similar. And then, there is still risk of mixing AMC from Nix with native distro's AMC. Another "problem" is that AMC from Nix still uses many things from outside of Nix (LaTeX, fonts) so determinism is not fully guaranteed.

Anyway, even thought the PR is not perfect, it makes AMC work definitely better than it was before.
