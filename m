From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Tue, 17 Jun 2025 06:30:56 +0000
Message-ID: <359191.c2979108310@nixpkgs.nixlore.dev>
In-Reply-To: <359191@nixpkgs.nixlore.dev>
References: <359191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359191#issuecomment-2979108310
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wasn't talking about overrides specifically, rather inheriting meta in general in package expressions. Due to the inherent breakage of `meta.position` it's a bad practice to inherit meta wholesale and should be corrected irrespective of this PR. Here's an example I fixed: #334036

Okay, you’re right: I didn’t realize that already happened with `builtins.unsafeGetAttrPos "description" attrs.meta`. I sort of feel like that should just be removed, though, or at least moved below the other non‐`meta` cases. I think `inherit (pkg) meta;` is a reasonable thing to want to do and applicable in many circumstances.

@pbsds Do you know why those examples aren’t already broken? Do they not have `meta.description` set?
