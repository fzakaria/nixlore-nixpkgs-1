From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Thu, 26 Dec 2024 23:42:55 +0000
Message-ID: <359191.c2563173125@nixpkgs.nixlore.dev>
In-Reply-To: <359191@nixpkgs.nixlore.dev>
References: <359191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359191#issuecomment-2563173125
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `meta.position` will become _too easy_ to override by mistake. For example the common pattern `meta = foobar-unwrapped.meta // { homepage = xyz; }` or `inherit (foobar-unwrapped) meta` will inherit the `position` of `foobar-unwrapped`.

Only allowing to override the `meta.position` when explicitly intended would be a way to solve this. Whether we want to opt into this by wrapping the position value (e.g. `meta.position = lib.mkForce ...`) or with a flag (e.g. `meta.__enableOverridePosition = true`) can be discussed. I lean towards the latter.
