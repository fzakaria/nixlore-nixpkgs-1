From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system: add arbitrary labels to options (`meta`/`labels`?)
Date: Wed, 09 Oct 2024 16:55:05 +0000
Message-ID: <305741.c2402837720@nixpkgs.nixlore.dev>
In-Reply-To: <305741@nixpkgs.nixlore.dev>
References: <305741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305741#issuecomment-2402837720
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse
> i want to validate that `options.**.meta` in `nixpkgs` isn't becoming a dumping ground for every individuals use case. i think that ends poorly...

100% agreed. I feel the same.

> where is `meta.arion-docker-compose-equivalent` set?

It doesn't exist, and it may never come to exist. It'd only be useful for documentation afaik, and `description` works fine for that.

Suppose it were useful, then arion should be able to use it without any additions to Nixpkgs. Either `meta` could be free-form, or it could be checked by "declarations" in, say, `_module.optionMeta`. That would allow anyone to declare new `meta` fields, without centralizing them in Nixpkgs.
