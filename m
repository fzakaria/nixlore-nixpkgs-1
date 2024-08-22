From: "matko" <matko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `swiProlog` with lsp in `extraPacks` no longer builds
Date: Thu, 22 Aug 2024 15:15:02 +0000
Message-ID: <336326.c2304953930@nixpkgs.nixlore.dev>
In-Reply-To: <336326@nixpkgs.nixlore.dev>
References: <336326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336326#issuecomment-2304953930
X-GitHub-Login: matko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can resolve this with a patch to SWI-Prolog to respect `git(false)` in the `pack_install` options, then adding that option to our invocation.

I submitted a PR to SWI-Prolog (SWI-Prolog/swipl-devel#1307). If upstream merges this, we can just apply the same patch to stable.
