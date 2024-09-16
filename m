From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: broaden `useCcForLibs` condition
Date: Mon, 16 Sep 2024 05:48:01 +0000
Message-ID: <341715.c2352059686@nixpkgs.nixlore.dev>
In-Reply-To: <341715@nixpkgs.nixlore.dev>
References: <341715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341715#issuecomment-2352059686
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally an old `gcc` is not guaranteed to work with too new `libstdc++` (and the other way around). Luckily `nixpkgs` tries to use the latest version in most places (or almost the latest). So you don't see an immediate breakage.

Ironically the comment around `useCcForLibs` only mentions `-L` / `-B` (and those are slightly better at mixing version range). But the primary problem is `-isystem` headers.
