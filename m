From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Thu, 04 Sep 2025 12:42:06 +0000
Message-ID: <421201.c3253518566@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3253518566
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we discussed on Matrix I remember the conclusion being that we should have `nixpkgs-vet` or similar check for it, because otherwise it would inevitably creep in. I still think that’s a good idea.

> It might not be easy to convince a maintainer that your new special package with its small number of initial users should warrant extra complexity in their domain.

This is not the only outcome – other alternatives are that the contributor who requires the variant takes separate maintenance responsibility for it, the expression is decoupled from fragile monkey‐patching by being vendored into the package that needs the awkward variant, or that we decide it’s not worth packaging an old version or fork for the sake of another package. Not making maintainers implicitly responsible for downstream variants is part of the goal here, so them saying “no” is definitely anticipated.
