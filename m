From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] libgit2: drop all old versions
Date: Mon, 26 Feb 2024 15:48:46 +0000
Message-ID: <288149.r1901243386@nixpkgs.nixlore.dev>
In-Reply-To: <288149@nixpkgs.nixlore.dev>
References: <288149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288149#pullrequestreview-1901243386
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

LIBGIT2_NO_VENDOR doesn't seem to work for some reason. I noticed that cargo-audit's binary doesn't link against libgit2, so I removed it from `buildInputs` and recompiled which succeeded. So it seems that LIBGIT2_NO_VENDOR doesn't have an effect for some reason and some packages (e.g. cargo-audit) don't support the latest libgit2 version.
