From: "FrothyMarrow" <FrothyMarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: handle duplicate grammars
Date: Tue, 03 Sep 2024 23:15:19 +0000
Message-ID: <339076.c2327608183@nixpkgs.nixlore.dev>
In-Reply-To: <339076@nixpkgs.nixlore.dev>
References: <339076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339076#issuecomment-2327608183
X-GitHub-Login: FrothyMarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see one issue: Grammars are being filtered based on the meta information, but during the copy process, this meta information is dropped. This would create the same issue when different revisions of the same grammar exist.

As mentioned in https://github.com/NotAShelf/nvf/issues/368, the revision info can be appended to the grammar filename since treesitter only looks for filetype at the start of the filename, ignoring the rest.

I doubt anyone is including different versions of the same grammar, but for sake of correctness we should handle that edge case.
