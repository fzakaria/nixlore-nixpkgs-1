From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add git signature verification
Date: Sun, 03 Nov 2024 03:37:41 +0000
Message-ID: <330457.r2411763049@nixpkgs.nixlore.dev>
In-Reply-To: <330457@nixpkgs.nixlore.dev>
References: <330457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330457#pullrequestreview-2411763049
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your patience in waiting for a reviewer.

I'm approving the approach. As I understand it, that is:

1. Clean the git checkout if needed in the fixed-output derivation.
2. Do the signature checking in a separate derivation. I buy your argument that the current FOD implementation makes these sorts of verifications _in nix code_ hard to get right.

I'd like to see three "neatness" changes:

1. Move the hook into `nativeBuildInputs`
2. Move the verifying Nix code into its own file (maybe `pkgs/build-support/fetchgit/verify.nix`)
3. Import and use that code if the user requests it.

I also wonder if you need to copy the contents from fetchresult, and whether you could just make out be a symlink to the fetchresult.
