From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [enhancement] Detach setup hooks from `setupHook`
Date: Mon, 05 Aug 2024 03:03:07 +0000
Message-ID: <331858.c2268081680@nixpkgs.nixlore.dev>
In-Reply-To: <331858@nixpkgs.nixlore.dev>
References: <331858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331858#issuecomment-2268081680
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An extra benefit of this detached approach is that it can be made more generic.

Two examples:
- Meson is currently written in Python, however it has at least one good implementation in C:  Muon
- Ninja is currently made in a mix of Python and C++, however it has at least one good implementation on C: Samurai

A more generic mesonHook can be written so that we can create an alias like `muonHook = mesonHook.override { meson = muon}` and the same about Ninja and Samurai.
