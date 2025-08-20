From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xf86-{input,video}-*: remove darwin exclusions
Date: Wed, 20 Aug 2025 17:51:25 +0000
Message-ID: <399650.c3207478257@nixpkgs.nixlore.dev>
In-Reply-To: <399650@nixpkgs.nixlore.dev>
References: <399650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399650#issuecomment-3207478257
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azuwis something's fishy about xorg on darwin, the same `xquartz` failure can be reproduced in other PRs: https://github.com/NixOS/nixpkgs/pull/413053 When this happens, I see that the `xinit` hash-path that is used when `xquartz` is built differs from the one seen when `xinit` is built. So there are two different `xinit`s it seems, with different contents (one has `launchd` related `/etc/` files, one doesn't). I was banging my head over this issue for a while now with no clear understanding of what happens. Interestingly, Hydra doesn't seem to register any such failures.
