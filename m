From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Git: 2.48.1 -> 2.49.0
Date: Mon, 17 Mar 2025 10:33:36 +0000
Message-ID: <385402.c2729002529@nixpkgs.nixlore.dev>
In-Reply-To: <385402@nixpkgs.nixlore.dev>
References: <385402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385402#issuecomment-2729002529
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure,  if the src of a derivation points to a commit and uses the `.git` for extracting the revision description, that can change without changing the commit hash as one can create a tag pointing to a commit and that does not changes the commit, nor the hash isn't it?

Correct, that would not change the Git commit hash. However, it would change the hash that Nix computes, because that is calculated based on the entire contents of the output directory, including – if it hasn't been deleted in the `postFetch` phase – the entire contents of the `.git` directory.

The point of fixed output derivation is that, because some of the inputs come from network sources, we can't control them at all. There are a lot more ways things can go wrong than just someone changing a tag. See, for example, #385407. Fixed output derivations include the fixed hash of the output to ensure the build is pure regardless of changes in upstream packages.
