From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Attaching more kinds of data to packages?
Date: Fri, 17 Nov 2023 02:13:13 +0000
Message-ID: <295029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295029
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious what you think about taking something I've been doing with resholve and applying it more broadly within nixpkgs. I'll start with a little background on what I've been doing, and _then_ I'll get to the point :)

---
One of the trickier problems resholve has to wrestle with is how to find/replace commands lurking in the arguments to other commands (like `find ... -exec rm {} +`).

It's the kind of problem we can only take bites out of:

1. First we perform some static analysis and use it to ignore the safest subset of executables: those we have scanning rules for and the scanner finds no evidence of a well-known exec API.

2. Then we scan for executables that look like exec wrappers to apply the analysis from the underlying executable to the wrapper.

3. Since the first analysis produces a lot of false positives (the executable uses exec but not on a CLI argument, executables we have no rules for scanning, etc.), there are systems for overriding the automated analysis with human judgements. (Everything left at this point is singled out for more scrutiny--but that's beyond the scope of my query.)

resholve itself doesn't actually generate the analyses. It just accepts a directory with text files that encode the information. The proof-of-concept implements this as a separate tool called `binlore` which includes a Nix function to run the analyses on a single input and output each analysis as `$out/execers` and the other as `$out/wrappers`. (I realize this is similar to `$out/nix-support/*`, but I didn't want to dump something ~unofficial/tangential in that namespace.)

`binlore` also bundles a ~centralized collection of overrides to apply when they are a prefix match for the package name. It's also possible to add decentralized overrides where the resholve API is used.

---

I think it might be interesting to explore this idea more broadly/officially in nixpkgs. 

I imagine this taking the form of a generic mechanism for attaching details like this (and probably a community mechanism for debating what to include?) for a few reasons:

- An override mechanism that works by string matching at the left hand of package names has obvious problems. It's a compromise that enabled me to work independently without a tight coupling to package versions, but it would be much more accurate to be able to directly add overrides to expressions/packages. 

- Some information is cheaper and/or more accurate when generated at build time.
	- All of the wrapper generators, for example, could publish a wrapper->wrapped mapping as they go. This can hold whether it's a shell wrapper, or a binary wrapper, or a wrapper in some other interpreted language.

	- binlore performs static analysis directly on the executable because it's the lowest-common-denominator, but some decisions can inevitably be simpler or better with build-time access to source.

- I might be the only person ~dumb enough to try to tackle resholve's problems from scratch, but I suspect people will come up with interesting uses for a generic mechanism if we remove hurdles. Some examples:

	- Imagine we set up an ~experiment to run `strings` on everything in every package's $out and save an analysis containing every string that looks like a non-store absolute path. 

	    - Someone could build tooling that leverages that information to help us identify hardcoded executables and config files that might point to packaging problems. 

	    - Someone else could probably leverage it to build a tool that tries to ~blame packages in your profile/PATH/store that might be responsible for some poorly-named dotfile.

	- Someone might find it interesting to start accumulating information on what environment variables a various executables and their wrappers read/set/modify.

	- Someone might find it interesting to start accumulating information on which packages have behavior such as accessing the network, homedirs, etc.

	- It could give us a way to record environment dependencies that aren't satisfied by the package itself.

	- Automatically-aggregated information on APIs in use might be really interesting to researchers, and attracting these kinds of researchers to Nix/Nixpkgs may pay dividends.

	- As noted in [this discourse comment](https://discourse.nixos.org/t/my-wishlist-for-nixos-security-in-2024/34999/32?u=abathur), there may be interest/value in computing and attaching SBOM information.

- When it's generated/attached broadly, the wisdom of crowds can help improve the quality of any information and build leverage for everyone.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295029
