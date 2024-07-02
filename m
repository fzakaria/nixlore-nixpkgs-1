From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.{jax,jaxlib,jaxlib-bin}: 0.4.28 -> 0.4.32
Date: Tue, 02 Jul 2024 01:19:05 +0000
Message-ID: <318995.c2201605210@nixpkgs.nixlore.dev>
In-Reply-To: <318995@nixpkgs.nixlore.dev>
References: <318995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318995#issuecomment-2201605210
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks and welcome @vam-google! I'll try to be brief (EDIT: I failed) and not parrot what has already been said.

Regarding "our workflow", my response[^1] in the jax repo touches on the subject a bit. What I didn't mention is parallel goals such as customization, inspectability, etc. There's some benefits we get from being able to make all of our software use exactly the same python interpreter arbitrarily customized at the user site. <HERE WAS A CHUNK OF TEXT REPEATING SAMUEL'S POST IN DIFFERENT WORDS>

The removed piece:

> As Gaetan mentions, Bazel and Nix take on some of the same responsibilities. As Samuel says, Nix only really implements two concepts: an immutable "store", and the singular way to extend the store, using programs that convert a pre-defined set of inputs into a pre-defined set of outputs. These are run in isolation to ensure that no other inputs can be read and no other outputs can be written; this all of course must sound very familiar and resembling "Bazel ignoring <...> the actual environment". Maybe to emphasize the differences instead, neither Nix nor Nixpkgs have anything like `cc_library` or `cc_executable`: at this level of detail we just delegate to tools like meson and cmake, and rely on the sandbox. In this sense Nix is a subset of Bazel, but this is often a positive: e.g. a project that uses Nix as a development tool will likely use cmake/meson exactly the same way it would without Nix, and so is easier to consume in other environments.

(end of the removed piece)

> to know ...if it is a technical breakage or more in the realm of ... policies

I'd say it's both. I highlighted some of the technical aspects in the other response[^1], although I think that was just the first iteration. As for the policies, this has to do with your other question:

> ...more in the realm of ... policies? <...> ...how reproducibility is defined in Nixpkgs?

Some of our "derivations" are actually non-deterministic (parallelism, scheduling, etc) so it's more common that we'd talk about "repeatability"... but to really answer your question, I'd rather think in terms of "complexity" instead. In particular, the cost we must pay now to be able to bootstrap a piece of today's software from scratch, say, ten years later. In the first approximation (let's say, compatible hardware and such belong in the 0th), our main threat are these "FODs" that Samuel has mentioned, for two reasons: many of them are the roots of our dependency DAG (and all roots are FODs), and they also are impure (allowed network). Thus at the very least, one had better archived all of the FODs. Thus, we want fewer and smaller FODs. From this point of view, having a piece of source code as a root is preferable (less "complex") to having a collection of large non-inspectable platform-specific binaries. Our ideal would be a full-source bootstrap similar to what Guix does[^2], but there are tradeoffs involved and we currently make different choices.

It was also in this limited sense that I called the downloaded binaries "questionable [in] origin" and "random"

[^1]: https://github.com/google/jax/issues/22216#issuecomment-2201499630
[^2]: https://guix.gnu.org/en/blog/2023/the-full-source-bootstrap-building-from-source-all-the-way-down/
