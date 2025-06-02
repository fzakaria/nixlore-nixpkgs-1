From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logseq: won't start - killed
Date: Mon, 02 Jun 2025 11:47:09 +0000
Message-ID: <413094.c2930268932@nixpkgs.nixlore.dev>
In-Reply-To: <413094@nixpkgs.nixlore.dev>
References: <413094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413094#issuecomment-2930268932
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume similar to the issue in https://github.com/NixOS/nixpkgs/issues/404821
which has been solved by https://github.com/NixOS/nixpkgs/pull/405683
(I haven't backported it to stable 25.05, because I forgot)

Please try out the `logseq` package from nixpkgs-unstable.

You can add it temporarily to your path by running either of the two commands:
`nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz -p logseq`

`nix shell github:NixOS/nixpkgs/nixpkgs-unstable#logseq`

then try running `logseq` from the CLI.

If you can confirm that it fixes your issue, I'll go ahead and backport my PR to stable
