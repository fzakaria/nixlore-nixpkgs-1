From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_treewide:_don=E2=80=99t_set_`ulimit_-n`_in_buil?= =?utf-8?q?ds?=
Date: Mon, 25 Nov 2024 22:29:10 +0000
Message-ID: <351783.c2499166393@nixpkgs.nixlore.dev>
In-Reply-To: <351783@nixpkgs.nixlore.dev>
References: <351783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351783#issuecomment-2499166393
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve dropped the `stdenv` commit. This is still likely to make things break more under `sudo nix build …` and such? But arguably that’s a footgun, especially if you don’t configure good limits yourself. Hydra having low limits would have kept it mostly working in the past, but all bets are off now.
