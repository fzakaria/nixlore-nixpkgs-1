From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: make meta.position overridable
Date: Mon, 01 Jul 2024 17:17:59 +0000
Message-ID: <295973.c2200662051@nixpkgs.nixlore.dev>
In-Reply-To: <295973@nixpkgs.nixlore.dev>
References: <295973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295973#issuecomment-2200662051
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean by "should prevent overrides" here? or rather why?

The five fields that are made consistent in this function are `unfree`, `broken`, `unsupported`, `insecure`, and `available`. Earlier in this file, the `checkValidity` function did work to turn the `args.meta` values into consistent fields. So if we were to place ` //args.meta` _after_ the block I cited, the meta values would be inconsistent.

Imagine a derivation with `meta.insecure = "lol"`. We want the actual insecurity check that was performed above, not that value.

As I understand it, anyway.
