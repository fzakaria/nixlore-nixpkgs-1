From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: inherit {base,extra}Modules
Date: Fri, 18 Oct 2024 11:15:04 +0000
Message-ID: <349163.c2422227992@nixpkgs.nixlore.dev>
In-Reply-To: <349163@nixpkgs.nixlore.dev>
References: <349163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349163#issuecomment-2422227992
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening a draft, I was wondering if the proposed behaviour would read as surprising, unintuitive or wrong to someone previously familiar with the module. That is now clear enough. The old behaviour should not be changed under the same name. At the most, a new behaviour under a new name may be considered.

The documentation for the old behaviour is to be updated: that both `{base,extra}Modules` are ignored by design (this is a surprising behaviour at least to me)

I'm still uncertain as to the purpose of `extraModules`, at the point they seem like an ad hoc hack for specialisations.

> Preferably the first. That way it's clear what goes into the container. I guess the word I was looking for was portability; being able to reproduce it as part of a different system, which in this case is merely a different host.

Having slept on it, I maybe see better where you're coming from and am reconsidering my motivations. The lens I've been looking through, the use-case, is that the artifact to be kept portable is not a set of individual containers, but the collection of containers as a whole. The entrypoint would produce the collection, not a single container. The individual containers might move between machines defined in a single monorepo, which all share the same "extra modules". The machines and containers might be populated using something like `readDir` to hide the friction, which is helped by having the augmented definition of `nixosSystem`.
