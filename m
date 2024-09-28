From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial: make symlinkJoin support pname+version alone
Date: Sat, 28 Sep 2024 00:10:15 +0000
Message-ID: <344645.c2380305377@nixpkgs.nixlore.dev>
In-Reply-To: <344645@nixpkgs.nixlore.dev>
References: <344645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344645#issuecomment-2380305377
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Handling this request in full is possible, but I'm not sure if I like it.

Here's my attempt, designed to be placed after in the `let` block.

```
assert lib.assertMsg (args_ ? name -> !(args ? pname || args ? version) "symlinkJoin requires either `name` or `pname` and `version`; to fix this, remove `name` or both of `pname` and `version`"
assert lib.assertMsg (args_ ? pname == args_ ? version) "symlinkJoin requires `pname` and `version` to be specified together";
```
