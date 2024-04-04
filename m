From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add xor
Date: Thu, 04 Apr 2024 19:29:00 +0000
Message-ID: <301556.c2038053250@nixpkgs.nixlore.dev>
In-Reply-To: <301556@nixpkgs.nixlore.dev>
References: <301556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301556#issuecomment-2038053250
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `xor` is the same as `!=` for booleans, so we don't even need a new `lib` function :D

I don't disagree, but explicitly naming it `xor` helps ensure people don't reach for strange hacks. It's not a strict necessity, but more of a UX affordance so silly stuff doesn't get written.

Take a look at the diff for the three different overly-complicated xor impls I came across. Perhaps consider it just filling out the missing piece in `lib.{and,or}` vs `lib.bit{And,Or,Xor}`.

This implementation also ensures that the arguments _are_ in fact booleans by inverting them, which is invariant under xor anyway. It seems easy for `x != y` to accidentally fail to ensure there's not some weird typing going on.
