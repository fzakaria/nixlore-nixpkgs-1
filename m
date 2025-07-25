From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: oterm (collateral damage of `textual` being now marked as broken)
Date: Fri, 25 Jul 2025 18:40:17 +0000
Message-ID: <425335.c3119947909@nixpkgs.nixlore.dev>
In-Reply-To: <425335@nixpkgs.nixlore.dev>
References: <425335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425335#issuecomment-3119947909
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I'm not sure how the top-level tree-sitter (`pkgs/development/tools/parsing/tree-sitter`) is related to the textual breakage

Well, it's just because some grammars like `tree-sitter-markdown` (which is used by `textual` IIRC) are broken after the revert I think, and thus I introduced a mechanic to pin them.

Pushed https://github.com/NixOS/nixpkgs/pull/428416 and https://github.com/NixOS/nixpkgs/pull/428417.

Edit: welp, I guess @GaetanLepage beat me to it. I made the commits this morning, but I only pushed it just now...
