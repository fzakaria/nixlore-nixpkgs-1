From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.reflex(-dom): override or jailbreak deps on GHC 9.12
Date: Thu, 30 Jan 2025 22:54:12 +0000
Message-ID: <377954.c2625782649@nixpkgs.nixlore.dev>
In-Reply-To: <377954@nixpkgs.nixlore.dev>
References: <377954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377954#issuecomment-2625782649
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I guess in theory we could put warnings like that on all overrides, right?
> 
> The `foo = self.foo_1_2_3` will becomes missing attributes by the time `foo.version == "1.2.3"` no?

Well yes, but normally we kinda mindlessly advance the underscored overrides further, because we do not readily know which the minimal viable version for that package is. It could be that at the point where LTS advances foo to 1.2.3, we are already at foo_1_3_4 without noticing that we can actually fallback to the default now.
