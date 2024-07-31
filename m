From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Wed, 31 Jul 2024 14:26:55 +0000
Message-ID: <318614.c2260655576@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2260655576
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No idea what you mean, can you elaborate?

E.g. we declare `setupHook = ./setup-hook.sh` in cmake.
Any and every change in `setup-hook.sh` - even fixing a comment - needlessly rebuilds cmake itself.

In Waf we have `waf` and `waf.hook`. This way a rebuild of waf is avoided.
