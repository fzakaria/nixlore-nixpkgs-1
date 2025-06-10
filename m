From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] check-meta: add a teams attribute
Date: Tue, 10 Jun 2025 16:15:35 +0000
Message-ID: <394797.c2959892576@nixpkgs.nixlore.dev>
In-Reply-To: <394797@nixpkgs.nixlore.dev>
References: <394797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394797#issuecomment-2959892576
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like that check was already broken, and this simply brought it to light by making the check more explicitly broken.

The check wasn't super broken. The check only listed things as unmaintained if explicit `maintainers = []` was set, with the intention of not flagging trivial builders or fixed output derivations. Arguably packages with no `meta.maintainers` set should have been reported as unmaintained - but objectively the correct thing to do here would have been to try and restore as close to old behavior as possible, which would have been:
```nix
  (attrs ? meta.maintainers || attrs ? meta.teams) && (attrs.meta.maintainers or [] == []) && (attrs.meta.teams or [] == [])
  ```
