From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: fex-emu
Date: Sun, 12 Jan 2025 12:21:58 +0000
Message-ID: <373165.c2585712414@nixpkgs.nixlore.dev>
In-Reply-To: <373165@nixpkgs.nixlore.dev>
References: <373165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373165#issuecomment-2585712414
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First non-trivial thing is that the source repo includes some submodules with pre-built binaries for testing. In order to be able to say `sourceProvenance = [ lib.sourceTypes.fromSource ];` with confidence it's best if these are not present during building.

Fortunately according to the maintainer this is a supported use-case: https://github.com/FEX-Emu/FEX/issues/4267
He even provided a list of further directories that we can remove from the source tree to reduce its size further.

This can either be solved with a `postFetch` hook, or we might want to add a new option to `fetchgit` to filter submodules.
