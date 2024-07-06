From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils: also move queries
Date: Sat, 06 Jul 2024 09:07:13 +0000
Message-ID: <321550.c2211714455@nixpkgs.nixlore.dev>
In-Reply-To: <321550@nixpkgs.nixlore.dev>
References: <321550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321550#issuecomment-2211714455
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that this shouldn't be done for `nvim-treesitter.withAllGrammars` or `nvim-treesitter.withPlugins`. It results in duplicate query files in rtp (first one found in rtp is actually used if there is no `extends` modeline). The ones bundled with nvim-treesitter are tested and/or adapted for neovim. But the ones provided with parsers repository are not guaranteed to work in neovim (because there is no standard, especially for predicates). But for parsers that is installed separately without nvim-treesitter they can be useful.
