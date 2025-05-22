From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_z3:_4.14.1_=E2=86=92_4.15.0,_z3=5F4=5F14:_drop?=
Date: Thu, 22 May 2025 09:45:13 +0000
Message-ID: <407728.c2900582540@nixpkgs.nixlore.dev>
In-Reply-To: <407728@nixpkgs.nixlore.dev>
References: <407728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407728#issuecomment-2900582540
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean it's better to just `doCheck = false;` on `deal-solver`? `ugarit` seems to have been failing all year now: https://hydra.nixos.org/build/282774563 so I suppose that is unrelated to this PR. To fix it though, I think we'd need to add a patch to `posix-extras` in `ugarit/eggs.nix` that includes `#include <sys/sysmacros.h>`.
