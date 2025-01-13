From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/cli: add wrappingValueString option to `toGNUCommandLineShell`
Date: Mon, 13 Jan 2025 01:46:54 +0000
Message-ID: <373332.c2586036478@nixpkgs.nixlore.dev>
In-Reply-To: <373332@nixpkgs.nixlore.dev>
References: <373332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373332#issuecomment-2586036478
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see the trouble now. The code for `optionValueSeparator` ensuring it got split into two list elements *did* have a purpose - it ensured that the behavior would be valid with `lib.escapeShellArgs`, which is used by `toGNUCommandLineShell`. I'll revert all those changes, then. It makes the code longer, but then there shouldn't be any lib tests to change, and `nixpkgs-review` shouldn't return any breakages.
