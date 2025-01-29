From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.types.submodule: deprecate the submodule family
Date: Wed, 29 Jan 2025 21:33:52 +0000
Message-ID: <377718.c2622902100@nixpkgs.nixlore.dev>
In-Reply-To: <377718@nixpkgs.nixlore.dev>
References: <377718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377718#issuecomment-2622902100
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am aware of the problem, and part of me wants to do it, but I believe doing this just isn't worth the human cost of annoying messages and making all the changes.

Maybe this could be done in a future where all "non-programming"¹ submodules have become [`types.record`](https://github.com/NixOS/nixpkgs/pull/334680), but that's probably not realistic either.

I would definitely block it on #334680 (records) anyway, because it provides a slightly better alternative for many submodules.

¹ I would call use of `imports` "programming" because of its similarity to function application (scopes, variable substitution of sorts). `record` is "merely" types or schemas, but it's more capable in that domain thanks to optional fields. Indeed `types.submodule` is the worst of both worlds.
