From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Sun, 17 Aug 2025 09:46:41 +0000
Message-ID: <419255.c3194272091@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3194272091
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [architecture graph](
https://github.com/NixOS/nixpkgs/blob/bd54b5e47f0a7858336b38fa30aaea7541841eb5/pkgs/build-support/deno/fetch-deno-deps/generic-fetcher-architecture-docs.md) i have a few immediate questions:

- Does this PR introduce two different lockfile transformers and two different fetchers?
- ~Why is the architecture document not part of this PR? Including it here would make it much easier for us (and future maintainers) to understand and maintain the builder, rather than having the plan only in a separate commit on your fork.~

- I find the build/eval-time line a bit confusing — though this may just be a matter of taste. Could you clarify how you see that boundary?

- What do you mean by “Nix realm”?
- What is `common lockfile` is that a custom format just for this pr? Sounds like the transformer(s) could have a spec. and unit tests.
- Some terms would benefit from clarity. I.e. `dependency cache` -> is this the deno cache?
- You could make all term specific to your problem, `language-package-manager` -> `deno`. finding a generic abstraction for all problems of the same kind is not necessarily a concern for this pr.

~Also, since we’re actively discussing the design doc, it feels like it really should be added to this PR so the implementation and its rationale live together.~ EDIT: just realized the file was there, i just happened to scroll over it in the long list.
