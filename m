From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: use .finalPackage for ease of overriding
Date: Wed, 24 Jul 2024 18:15:38 +0000
Message-ID: <329662.c2248635504@nixpkgs.nixlore.dev>
In-Reply-To: <329662@nixpkgs.nixlore.dev>
References: <329662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329662#issuecomment-2248635504
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>However, I personally think the final result will look better if you'd replace the `self` usages with `finalAttrs.finalPackage`. I understand that this will enlarge the diff, so probably it will be better to do it after https://github.com/NixOS/nixpkgs/pull/327653 is merged, […]

The aforementioned PR already removes unnecessary uses of `self`, leaving us with `pkgs` attribute and tests. For this, I’ve been thinking that we could use `nodejs` argument from `callPackage` (perhaps with an explicit `__splicedPackages` where needed) because splicing does not work for `finalAttrs.finalPackage`. That said, splicing also doesn’t for with `self`, so this change looks OK to me. And thanks for making this change small!
