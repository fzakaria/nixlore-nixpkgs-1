From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/meta: add platform constraints algebra (adisbladis alternative)
Date: Thu, 07 Nov 2024 18:02:41 +0000
Message-ID: <348281.c2462900048@nixpkgs.nixlore.dev>
In-Reply-To: <348281@nixpkgs.nixlore.dev>
References: <348281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348281#issuecomment-2462900048
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could perhaps have our cake and eat it too by making each step of the way not a boolean value but an attrset containing both the computed boolean value and the rest of the expression tree.

That would allow for declaration without special functions needed to interpret a given expression and be entirely introspectable at the same time.

My hope is also that lazyness could (in the hot path that only cares for the boolean values) save us from allocating the nested attrsets until they're actually accessed, though I don't have particularly high hopes for the Nix evaluator to do the right thing here.
