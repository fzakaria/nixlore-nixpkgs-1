From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Type checking is broken when using `oneOf`
Date: Sun, 25 Aug 2024 16:18:17 +0000
Message-ID: <337108.c2308911797@nixpkgs.nixlore.dev>
In-Reply-To: <337108@nixpkgs.nixlore.dev>
References: <337108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337108#issuecomment-2308911797
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> config.system.checks = [ pkgs.runCommand "repro" { } "echo ${builtins.toString config.example}" ];

This line is broken to begin with. First of all, you need to add parens around your runCommand because otherwise, this is a list of the function and its arguments and that's not your intention here I assume.

Next, `config.example`'s type cannot reliably be toString'd as it can be an attrset for which there is no string representation.

Fix those two issues first and then show us the exact error message again. Please also mark your non-reproducers clearly as such and perhaps hide them inside of a `` block.
