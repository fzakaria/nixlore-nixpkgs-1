From: "tarneaux" <tarneaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-abbr: >=v6.2.0 hangs on `_abbr_init:dependencies`
Date: Sun, 15 Jun 2025 16:05:43 +0000
Message-ID: <417007.c2974155053@nixpkgs.nixlore.dev>
In-Reply-To: <417007@nixpkgs.nixlore.dev>
References: <417007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417007#issuecomment-2974155053
X-GitHub-Login: tarneaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I had to make a guess, some file is not getting installed, maybe a file added in zsh-job-queue v2 ?

@olets Can you double-check that the following are the only files that need to be installed ?

- `*.zsh` to `$out/share/zsh/zsh-abbr/`
- `completions/*` to `$out/share/zsh/zsh-abbr/completions/`
- `zsh-job-queue/*.zsh` to `$out/share/zsh/zsh-abbr/zsh-job-queue/`
- `zsh-job-queue/completions/*` to `$out/share/zsh/zsh-abbr/zsh-job-queue/completions/`
