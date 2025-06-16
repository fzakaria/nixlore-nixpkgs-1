From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Mon, 16 Jun 2025 13:11:59 +0000
Message-ID: <359191.c2976603064@nixpkgs.nixlore.dev>
In-Reply-To: <359191@nixpkgs.nixlore.dev>
References: <359191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359191#issuecomment-2976603064
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that `meta.position` will become _too easy_ to override by mistake. For example the common pattern `meta = foobar-unwrapped.meta // { homepage = xyz; }` or `inherit (foobar-unwrapped) meta` will inherit the `position` of `foobar-unwrapped`.
>

@pbsds That's already the case today and this PR doesn't change that.
I don't think this PR should be responsible for correcting that, it's scope creep.

Historically I have generally corrected those who write `inherit (foobar) meta;` to explicitly inherit the attrs they care about.
