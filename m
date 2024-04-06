From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: default fixupPhase bails if setuid files got installed
Date: Sat, 06 Apr 2024 14:14:15 +0000
Message-ID: <300635.c2041101391@nixpkgs.nixlore.dev>
In-Reply-To: <300635@nixpkgs.nixlore.dev>
References: <300635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300635#issuecomment-2041101391
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch sorry for that.

So, the immediate fallout (failing builds) seems fixed. However, there's a certain danger of this coming up again in different scenarios (6.6 will be the default on 24.05), so I'd file a bug against the Nix repo (haven't seen any so far, but will double-check). I agree with @lf- that we can probably drop the entire filtering, but if that leads to too much discussion, I'll probably file a patch that adds fchmodat2 as short-term solution because I'd rather not have the core issue in 24.05.
