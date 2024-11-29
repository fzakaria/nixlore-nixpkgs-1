From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't preserve ownership information in `defaultUnpack` hook
Date: Fri, 29 Nov 2024 19:49:45 +0000
Message-ID: <359873.c2508509259@nixpkgs.nixlore.dev>
In-Reply-To: <359873@nixpkgs.nixlore.dev>
References: <359873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359873#issuecomment-2508509259
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the [GNU coreutils manual](https://www.gnu.org/software/coreutils/manual/coreutils.html#index-_002dp-3):

> Using `--preserve` with no attributes listed is equivalent to `--preserve=mode,ownership,timestamps`.

Thus, what this patch drops is `--preserve=ownership`.

Since the contents in the Nix store do not need ownership (they are owned by `root`), I think this is a fine patch to take.
