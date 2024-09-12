From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Chicken: fix env vars
Date: Thu, 12 Sep 2024 15:24:28 +0000
Message-ID: <341237.c2346602942@nixpkgs.nixlore.dev>
In-Reply-To: <341237@nixpkgs.nixlore.dev>
References: <341237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341237#issuecomment-2346602942
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doing the former currently overrides the repository path completely, which means Chicken won't find its internal libraries anymore.

Can you explain how to repro this?

`CHICKEN_REPOSITORY_PATH=/var/empty $(nix-build -A chicken --no-out-link)/bin/csi -e '(import (chicken base))'` seems to work.
