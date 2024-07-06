From: "gungun974" <gungun974@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish-lsp: init at 1.0.7
Date: Sat, 06 Jul 2024 15:09:43 +0000
Message-ID: <320463.c2211793353@nixpkgs.nixlore.dev>
In-Reply-To: <320463@nixpkgs.nixlore.dev>
References: <320463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320463#issuecomment-2211793353
X-GitHub-Login: gungun974
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @leana8959 I'm not sure if there's a nix way of fixing the issue. But I just moved the log file to another location e.g.
> 
> ```
> lspconfig["fish_lsp"].setup({
>         cmd_env = {
>             fish_lsp_show_client_popups = false,
>             fish_lsp_logfile = "/tmp/fish_lsp_logs.txt",
>         },
>     })
> ```

Yes this is not an issue that I can fix with nix since by default `fish-lsp` want to write in the same directory of his directory and since it's the nix store, the program will just failed.

A quick way to solve this for the future can be to disable log by default but for now, changing with the env `fish_lsp_logfile` to a file in `/tmp` solve this issue.
