From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsp-ai: init at 0.7.1
Date: Fri, 27 Sep 2024 18:01:57 +0000
Message-ID: <343184.rc1778972210@nixpkgs.nixlore.dev>
In-Reply-To: <343184.rc1777975946@nixpkgs.nixlore.dev>
References: <343184@nixpkgs.nixlore.dev> <343184.rc1777975946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343184#discussion_r1778972210
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "lsp-ai";
> +  version = "0.7.0";
> +  src = fetchFromGitHub {
> +    owner = "SilasMarvin";
> +    repo = "lsp-ai";
> +    rev = "release/v${version}";

👋 I think there’s a bit of confusion here; GitHub release URLs are of the form `https://github.com/‹owner›/‹repo›/releases/‹tag›`, and so `releases/‹tag›` doesn’t work to refer to a Git tag in a fetch. However, what we’re talking about here is a *branch* named `release/v${version}` vs. a tag like `v${version}` or `refs/tags/v${version}` (the latter disambiguating when there is both a branch and a tag named `v${version}`, which is a thing that Git allows *for some reason*).

We cannot and will not ship a fetcher with a `rev` set to a branch name, because the fundamental property we want is that every fetch in Nixpkgs points to something reasonably expected to be immutable (a Git version tag or commit hash, a versioned tarball URL, etc.), whereas the whole purpose of branches is to push more commits to them (indeed, picking up those commits is the rationale being used here). Using a branch name here directly won’t work. The new commits won’t be picked up automatically; instead, there will simply be hash mismatches and general sadness. That is a blocking issue.

The two actual options are:

* Use a specific version tag and update it every time a new one is made.

* Pin the raw commit hash that is currently the HEAD of the corresponding `releases/…` branch, and periodically bump it.

There is no way to have Nixpkgs pick up a new version of a piece of software without a change being made to Nixpkgs that explicitly updates the pinned version and hash, and this is by design. If upstream recommends shipping the HEAD of their release branches and doesn’t cut tags in a timely manner, then we should manually pin and update commit hashes from that branch and use a version like `0.7.1-unstable-YYYY-MM-DD`. Otherwise, if tags are released frequently enough, we should simply use those. I don’t know enough about this project to determine what is best in this specific case and I don’t know what the upstream recommends, but I hope I’ve helped clear up some of the confusion here and clarify what the actual decision to be made is.
