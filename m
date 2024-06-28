From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Fri, 28 Jun 2024 16:58:38 +0000
Message-ID: <289684.c2197319757@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-2197319757
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @wrvsrx I still do not understand why you insist to build calibre from git sources instead of using a release tarball.
> 
> 1. User friendness. [Overriding](https://ryantm.github.io/nixpkgs/using/overrides/) is a common pattern in nixpkgs, this PR (and the new PR I will make) make it easier to cherry-pick other patches for users since they just need to apply the patch without changing the build phase and build inputs.

- I am informing you point blank. Anyone who is using an override to apply a patch to the translations must be prevented from doing so, because it's insane.
- Everything else is either already part of the default build rules, or covered by the fact that you SHOULD be un-vendoring multiple things via a separate runtime dependency, and which I have already told you NOT to download as a fetchFromGitHub. You have ignored me.

In short, you are the enemy of user-friendliness here, not me.

> 2. Safety. Think about [story of zk](https://news.ycombinator.com/item?id=40017310).

This is retroactive justification and not your original (lack of a) reason.

I'm also exceedingly skeptical that it makes sense as a rationale. Leaving aside the misspelling of the name of the thing in question, the xz hack was a story about social engineering, not reproducibility. In fact, the payload was checked into git and present in a git clone.

There were other changes in xz that were part of e.g. the CMakeLists.txt and didn't even require a generated autoconf script.

...

If you want to verify reproducibility, how about you reproducibly generate the source tarball, rather than use source code from git that requires additional dependencies and is only as reproducible as the giant binary blobs you vendor into nixpkgs instead?

Reproducing the tarball would also have the benefit of actually being useful to people outside of nixpkgs.

Note that you can prove most things are not a vulnerability either way. The text in a manpage isn't an attack vector. json lists of user agents aren't an attack vector as long as the source code doesn't try to `exec()` the contents. Many resources can be rm -rf'ed from the distribution tarball and regenerated the same way you would do so from a git clone. And in fact you have to regenerate it in order to correctly devendor assets that I described above should be devendored.


> 3. Reproducibility.

It is infinitely more reproducible to use a pregenerated manpage that never changes, than to generate one yourself that changes depending on the version of sphinx you have.

> 
> Some responses to your previous question:
> 
> 
> > Dependencies on sphinx, for example.
> 
> In nix `build time dependency` is different from `run time dependency`, sphinx is a build time dependency rather than a run time dependency. Users will only download calibre and its run time dependencies from nixpkgs' binary cache.

Thanks, I know. Every other linux distro has the exact same concept.

Do nix users never build packages themselves? But I thought your whole reason for doing this is because users might apply an override to the recipe!

So the target userbase for whom you want to away from PGP-signed tarballs to a git clone, is... people who are affected by needing to download build time dependencies.

> > You also add additional unwarranted problems for assets that you have no valid use case for modifying, and then have to apply patches to do that offline:
> > isocodes
> > translations
> > cacerts
> > user agents
> 
> Upstream has accepted my PR, so patch is no longer needed.

I'm not particularly worried about the patch specifically, so much as I am about the fact that user agents requires checking json blobs into nixpkgs.git, and translations has never required a patch (you just don't understand the calibre build system) but also requires build time dependencies such as sphinx, which is bad for users applying overrides.
