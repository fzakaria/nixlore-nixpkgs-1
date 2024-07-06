From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scripts/update: Set nix-update-script by default
Date: Sat, 06 Jul 2024 16:33:10 +0000
Message-ID: <325074.c2211813797@nixpkgs.nixlore.dev>
In-Reply-To: <325074@nixpkgs.nixlore.dev>
References: <325074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325074#issuecomment-2211813797
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just want to preface my comment with this: I'm opening this PR not to have it immediately merged, but just to get a discussion going.

> Why?

* `nix-update-script` works for a lot of packages, and if there's a package it doesn't work for, it's probably worth making an issue so it *can* be supported.
  * There's minimal harm to a non-functional update script. The auto update fails, and that's it. 
* It feels redundant having to include `passthru.updateScript = nix-update-script { };` in every package I upstream, and I imagine that others might feel the same way
* The documentation for `passthru.updateScript` is not easily discover-able to new contributors

Basically, much of the same rationale that would apply for https://github.com/NixOS/nixpkgs/issues/178468 or any other non-trivial change to default values.
