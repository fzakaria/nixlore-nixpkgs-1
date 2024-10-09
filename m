From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.mkOptions: allow arbitrary option metadata
Date: Wed, 09 Oct 2024 17:27:06 +0000
Message-ID: <341199.c2402896092@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199#issuecomment-2402896092
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> since `mkOption` should not need to know what a particular meta option is or why is was defined.

It would be up to a few of the many return sub-values of `evalModules`, not `mkOption`. It can't even have the knowledge to check it  - with that I technically agree; just not with the wider sentiment.
Unchecked attribute names allow typos to be ignored, and we don't allow this in package `meta` for example.

I'm ok to start free-form, if you think it's ok to introduce 

> So should we initially forward the bespoke attributes (description, defaultText, ...) ?

I'm not quite certain because I don't have a complete picture for how the migration would go.
My goals with this idea are to improve non-`meta` performance by reducing some allocations, and to tidy up the data model a bit. The cost-benefit of the latter is questionable, and of the prior it's unknown.

`//`-ing them in would imply a `//` operation in the function body of `mkOption`, where we have no laziness. (Besides the `meta //` where we do benefit from laziness)
This may have a measurable cost, so I'd like to have a more complete picture before committing to these changes.
Let's postpone that.

-----

So then that means the main code may be ok, but I do have a question. How do you plan to use this field? It doesn't seem that it's propagated to the `options` and docs generation, or if it is, option declaration won't work.

Could you add a test case showing how you'd like to use this? We have tests in `lib/tests/modules.sh` with files in `lib/tests/modules` (and a few in `lib/tests/misc.nix` iirc)

Could you add documentation in `nixos/doc/manual/development/option-declarations.section.md`?
