From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapNeovimUnstable: do not generate empty init.vim file
Date: Mon, 12 May 2025 12:14:29 +0000
Message-ID: <404061.c2872321126@nixpkgs.nixlore.dev>
In-Reply-To: <404061@nixpkgs.nixlore.dev>
References: <404061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404061#issuecomment-2872321126
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

even better than what I had in mind.

I rolled back the fix to check the test worked and the build failed with this misleading path store:

```
       For full logs, run:
         nix log /nix/store/cnbs70lasksj1r02fyskh3h7h3m2jadn-test-neovim-0.11.1-with-ftplugin.drv
```
         
which makes it tricker to find the failing test. I think you can replace the wrapped neovim with the default "neovim" instead of "nvim_with_ftplugin"
