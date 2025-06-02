From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib: expose via lib.nixos
Date: Mon, 02 Jun 2025 10:14:06 +0000
Message-ID: <413160.c2929848087@nixpkgs.nixlore.dev>
In-Reply-To: <413160@nixpkgs.nixlore.dev>
References: <413160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413160#issuecomment-2929848087
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS library is not part of `lib` as in the standard library, but it is already exposed via `lib.nixos` in the flake.

Preserving that attribute when extending `lib` would make things worse, not better.
We should move in the opposite direction, https://github.com/NixOS/nixpkgs/pull/398332, or `lib` will remain to be the most confusing thing when it comes to reasoning about dependencies.
