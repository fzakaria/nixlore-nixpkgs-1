From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Thu, 03 Oct 2024 14:10:04 +0000
Message-ID: <334680.c2391524755@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#issuecomment-2391524755
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor. Besides my earlier reasons, we've seen that [taggedSubmodule](https://github.com/NixOS/nixpkgs/pull/254790) is rather hard to implement in a complete way, whereas a solution based on `record` would be simpler, and sufficient for its purposes.

Probably it can even reuse `record` in whole - not duplicating its implementation. Its methods can easily retrieve the `type` value because definitions for `record` have no module arguments, fix-point, or unnecessary syntax, and when it knows the `type` value, it can get the right `record` type, merge a (`raw`) `type` field into that, and defer merging to this combined type. (That was probably hard to follow because everything is called "type" - I swear I'm not talking gibberish)

Anyway, I'd like to hear @infinisil's thoughts too.
