From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bleep: init at 0.0.7
Date: Thu, 22 Aug 2024 18:52:42 +0000
Message-ID: <321599.c2305425939@nixpkgs.nixlore.dev>
In-Reply-To: <321599@nixpkgs.nixlore.dev>
References: <321599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321599#issuecomment-2305425939
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you merged `master` back into your PR, getting the commits right now might become a mess easily, therefore feel free to close and recreate the PR, making sure that you follow the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).

So once you got the commits right, either by rebase/squash/fixup on your current PR or by creating a fresh one, feel free to ping me for a proper review.

----

Some additional notes:

1. Please move `platform` and `hash` into a `let`-binding. Especially `platform` doesn't seem to be used for anything but constructing the URL.
2. Instead of using `is*` predicates use "poor mans switch" to construct platform and hash, eg.
   ```nix
   let platform = {
     x86_64-linux = "x86_64-pc-linux";
     aarch64-darwin = "arm64-apple-darwin";
     # etc
   }."${stdenv.system}"; in …
   ```
