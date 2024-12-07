From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sat, 07 Dec 2024 21:27:01 +0000
Message-ID: <362844.c2525315624@nixpkgs.nixlore.dev>
In-Reply-To: <362844@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#issuecomment-2525315624
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. FWIW I did this in [sql](https://github.com/NixOS/nixpkgs/commit/a88a29b3f76f7d1de5725dcb981ae96f60be8c30) and added stats [ex1](https://github.com/paparodeo/nixpkgs/actions/runs/12214199236), [ex2](https://github.com/paparodeo/nixpkgs/actions/runs/12214197953), [ex3](https://github.com/paparodeo/nixpkgs/actions/runs/12214195727), [ex4](https://github.com/paparodeo/nixpkgs/actions/runs/12214188278).

Oh wow, this looks fancy !
Would you prefer that we have your implementation instead of mine ?
The motivation behind this PR is to later be able to add more information in the json (i.e. what to rebuild for each platform).



> I think the rebuilds should be done by paths rather than attributes given there is a many to one mapping of attrs to paths. ofborg will treat a new for platform path as a new package (it gets the new package label).

It is kind of already the case no ? Here are the definitions I went with. Note: By "item" I mean a tuple (platform, name) (ex: `python312Packages.torch.x86_64-linux`).
- **added:** any item that was not present before and now exists.
- **removed:** any item that was present before and is not anymore.
- **changed:** any item that was present before and is still there but which _value_ has changed. By _value_, I mean its set of out-paths.

At this stage, `tinymist.x86_64-linux` could be changed, while `tinymist.x86_64-darwin` removed and `tinymist.aarch64-darwin` added.

Now, where this gets slightly tricky is that we don't report those affected _items_ directly but only their names. I.e. we need to get rid of the platform. While in most cases, a single name will only end up in a single category, our (artificial) example of `tinymist` is hard to categorize.
Currently, the implementation will extract, for each category (`added`, `removed` and `changed`) the set of package names.
This means, that `tinymist` would here be listed in all three categories.

Having said that, this is not too crucial because what really counts is the number of rebuilds. The definition of rebuilds is precise and consensual:
```
#rebuilds = |added| + |changed|
```
where `added` and `changed` are items sets and are disjoint by construction.
