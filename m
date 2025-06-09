From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash-language-server: 5.4.0 -> 5.6.0
Date: Mon, 09 Jun 2025 09:20:27 +0000
Message-ID: <374405.c2955192586@nixpkgs.nixlore.dev>
In-Reply-To: <374405@nixpkgs.nixlore.dev>
References: <374405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374405#issuecomment-2955192586
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still no success with 5.6.0 :( - same error.

Yes, for that https://github.com/pnpm/pnpm/issues/5315 needs to be resolved, which may only happen in pnpm 10 (as they are no longer updating pnpm 9). I don't think we will see the upstream fix anytime soon :(

What I do for pnpm packages is using `build` instead of `deploy`, then do some clean up that is the job of `deploy`: `prune` to remove dev deps, remove larger node packages that are useless, remove `*.ts`, `*.map` files because they also have a large size then delete broken symlinks. See this package for an example https://github.com/NixOS/nixpkgs/blob/dd90a8666b501e6068a1d56fe6f0b1da85ccac06/pkgs/by-name/st/stylelint-lsp/package.nix#L37-L49
