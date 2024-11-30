From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use GHA eval to assign rebuild labels
Date: Sat, 30 Nov 2024 00:22:48 +0000
Message-ID: <359704.c2508751261@nixpkgs.nixlore.dev>
In-Reply-To: <359704@nixpkgs.nixlore.dev>
References: <359704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359704#issuecomment-2508751261
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for now we should also mirror what ofborg does, which turns out to be fairly cheap and easy with all the existing work: https://github.com/tweag/nixpkgs/commit/be4026af8d346c1137bc4f81827316fc9c917284 (this doesn't quite work yet, but that's the gist of it).

> Why don't we just simply make the maintainers the codeowners of their package's by-name directory?

Not a fan of duplicating the info in `meta.maintainers`. Could work but let's avoid it if possible.

> That would also drastically reduce the load on ofBorg too

As hinted at, it turns out that figuring out maintainers for changed attributes is very cheap, it only depends on the eval to finish. I think we can live with the 5 minute delay on that.

> declare its maintainers in a separate file that could be interpreted (or eval'd?) independently [...]
> This would be a first step towards package-eval-independent meta which we discussed in the contributors matrix channel a while ago.

I like that idea, I've wanted a package-independent `meta.nix` for `pkgs/by-name` for a while, and this is a great use case for it!
