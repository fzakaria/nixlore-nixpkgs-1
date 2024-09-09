From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR #321550 causes bugs with nix and markdown grammars
Date: Mon, 09 Sep 2024 14:44:06 +0000
Message-ID: <332580.c2338323460@nixpkgs.nixlore.dev>
In-Reply-To: <332580@nixpkgs.nixlore.dev>
References: <332580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332580#issuecomment-2338323460
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, reading the friendly manual answered a lot of my questions... I believe this is a bug in upstream, see https://github.com/nix-community/tree-sitter-nix/issues/84

BTW, `linkFarm` might create weird merge results if multiple duplicate grammars with different files are present (e.g. grammar `A` has a file `a.scm` and grammar `A-but-older` has a file `a.scm` and `b.scm`. If `A` comes before `A-but-older`, result derivation will have `a.scm -> A` and `b.scm -> A-but-older` which might create weird errors). We still would need to remove duplicates before feeding it to `linkFarm` (or I am being mistaken about how `linkFarm` works; I will need to experiment with it before filing a PR)
