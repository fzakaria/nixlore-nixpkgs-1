From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Sat, 29 Jun 2024 15:01:46 +0000
Message-ID: <262124.rc1659857404@nixpkgs.nixlore.dev>
In-Reply-To: <262124.rc1659683885@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.rc1659683885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1659857404
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v22.nix b/pkgs/development/web/nodejs/v22.nix
> @@ -15,9 +17,11 @@ buildNodejs {
>      ./bypass-darwin-xcrun-node16.patch
>      ./node-npm-build-npm-package-logic.patch
>      ./use-correct-env-in-tests.patch
> +    ./bin-sh-node-run-v22.patch
>      (fetchpatch2 {
> -      url = "https://github.com/nodejs/node/commit/534c122de166cb6464b489f3e6a9a544ceb1c913.patch";
> -      hash = "sha256-4q4LFsq4yU1xRwNsM1sJoNVphJCnxaVe2IyL6AeHJ/I=";
> +      url = "https://github.com/nodejs/node/pull/53373.patch";

I don’t think it’s possible to delete PR on GitHub without deleting repository (and the commit can be GCed if it is unreachable), but I understand your point w.r.t using landed commits. I’ll update this (and other PR URLs) tomorrow to use commit patch URLs.
