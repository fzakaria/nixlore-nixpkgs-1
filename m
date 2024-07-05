From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs: Allow passing `{host,build}Platform` directly + Nixpkgs fn docs
Date: Fri, 05 Jul 2024 21:10:02 +0000
Message-ID: <324614.c2211416092@nixpkgs.nixlore.dev>
In-Reply-To: <324614@nixpkgs.nixlore.dev>
References: <324614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324614#issuecomment-2211416092
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A string is shorthand for a `{ system = theString; }` platform attrset, that is correct.

Shorthand notations do add complexity, I agree, but most users the string notation is more than sufficient.
NixOS allows a string, so I feel like rejecting it here would cause at least as much confusion. Or is it just annoyance?
Ultimately it's a problem with `lib.systems.elaborate` then. It accepts mere strings, so we'd have to add our own check, or factor out the parts that don't convert a string to `{ system = theString; }`.




> Might it be reasonable to pass the same type that is used when defining it in the config itself?

What do you mean by "the config", the NixOS config? I think it already does that.
