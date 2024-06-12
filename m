From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: collate grammars
Date: Wed, 12 Jun 2024 07:05:07 +0000
Message-ID: <319233.c2162264627@nixpkgs.nixlore.dev>
In-Reply-To: <319233@nixpkgs.nixlore.dev>
References: <319233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319233#issuecomment-2162264627
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder what's the trade-off between copying the files into a new store path (less individual runtime dependencies, duplication of files in the store) versus symlinking from the new store path to the existing ones (avoids duplication of files in the store, keeps all individual store paths as runtime dependencies).

The startup time should be the same in both cases, I guess, assuming that resolving the symlinks is very cheap.
