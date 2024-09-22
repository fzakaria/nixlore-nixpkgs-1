From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.render-markdown-nvim: add nvim-treesitter dependency
Date: Sun, 22 Sep 2024 17:54:12 +0000
Message-ID: <343557.c2366894558@nixpkgs.nixlore.dev>
In-Reply-To: <343557@nixpkgs.nixlore.dev>
References: <343557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343557#issuecomment-2366894558
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it should not be too hard to test the plugin. add the dependencies into RTP (since nixpkgs infra doesn't do that yet) , open a markdown and see if if neovim errors out. like 
`nvim -c"set rtp+=${vimPlugins.nvim-treesitter}" -c "${render-markdown-nvim}" "PreviewMarkdown" -es  +quitall! `

Some tests are visible for reference at
https://github.com/NixOS/nixpkgs/pull/343769
