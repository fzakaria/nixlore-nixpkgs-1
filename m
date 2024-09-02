From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/nixpkgs-vet: 0.1.2 -> 0.1.4
Date: Mon, 02 Sep 2024 23:47:16 +0000
Message-ID: <339119.r2276207952@nixpkgs.nixlore.dev>
In-Reply-To: <339119@nixpkgs.nixlore.dev>
References: <339119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339119#pullrequestreview-2276207952
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in PMs, probably best not to add `pkgs.nixpkgs-vet`:
- It would be confusing because it's not the actual version of the tool that should be used to check CI. Instead `./maintainers/scripts/nixpkgs-vet.sh` should be used, which fetches the correct version (though it also needs to build it)
- CI won't be able to use the version from Nixpkgs, nor reuse its Hydra build results
- We'd be duplicating the Nix expression here, they could easily drift apart (and indeed did already here!)
- Nixpkgs-vet should be considered downstream from Nixpkgs. With the automated weekly update action we have in the Nixpkgs-vet repo, we'll be notified if any dependency breaks the build. I don't think there's a need for package maintainers to try to prevent build failures in Nixpkgs already.
- It's also just less confusing, less recursive references :)

Adding `libSrc` for the other purposes sounds fine though

Other than that and the couple comments, I think this looks good!
