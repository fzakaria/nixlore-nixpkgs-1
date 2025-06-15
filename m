From: "tarneaux" <tarneaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-abbr: >=v6.2.0 hangs on `_abbr_init:dependencies`
Date: Sun, 15 Jun 2025 16:40:04 +0000
Message-ID: <417007.c2974225743@nixpkgs.nixlore.dev>
In-Reply-To: <417007@nixpkgs.nixlore.dev>
References: <417007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417007#issuecomment-2974225743
X-GitHub-Login: tarneaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And running `printf 'initialization\n' > $JOB_QUEUE_TMPDIR/zsh-abbr/1750005359.3209362030--8d1a0b3a-ef42-400e-bace-a7e4b26e26a9` makes the bug come back.

Of course, removing it again suppresses the error like before. So this is an issue with zsh-job-queue not starting if there is already a file in `$JOB_QUEUE_TMPDIR/zsh-abbr/`.
