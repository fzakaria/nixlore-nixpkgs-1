From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add clarification on logical unit for each commit
Date: Wed, 31 Jan 2024 06:34:02 +0000
Message-ID: <285193.rc1472362930@nixpkgs.nixlore.dev>
In-Reply-To: <285193.patch.ca0b5ceb629c@nixpkgs.nixlore.dev>
References: <285193@nixpkgs.nixlore.dev> <285193.patch.ca0b5ceb629c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285193#discussion_r1472362930
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -509,7 +510,11 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
>  [commit-conventions]: #commit-conventions
>  
> -- Create a commit for each logical unit.
> +- Create a commit for each logical unit at the Nixpkgs level.
> +  This means that you should rarely break multiple changes in the same file into different logical units, because that's too fine-grained at the Nixpkgs level.
> +  Some cases where you'd do so are when each change is linked to a different change in Nixpkgs as a whole.
> +  For example, if you're refactoring multiple files due to the same change, this is considered a logical unit, and should be in the same commit.
> +  However, fixing different packages due to unrelated issues should ideally be in different commits, even if they're included in the same PR.

This might just be me, but this wording blurs my understanding of a logical unit. Previously, I would've thought that a logical unit meant a single change with a single intent, and that change or intent would be representable as a single short sentence in the commit message.

This however, seems to claim that any extra changes to the package would also be considered part of one commit. So if you have a pull request with the following commits, currently split up into what I'd previously call logical units:
```
package: 1.0.0 -> 1.1.0
         (also changes some dependencies that are a direct result
          of the package being upgraded)
package: clean up expression
package: add <name> as maintainer
package: add version test
```
Then that should be reduced to just `package: 1.0.0 -> 1.1.0`, and would still be considered a logical unit?

In my opinion, this makes the git history much more unclear and hard to read, and almost defeats the purpose of having this convention in the first place. At least, I'd not name it a logical unit, but rather a "per-package commit" or something of that sort.
