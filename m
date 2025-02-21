From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.1.10 -> 2.2.1
Date: Fri, 21 Feb 2025 07:13:35 +0000
Message-ID: <383596.c2673766015@nixpkgs.nixlore.dev>
In-Reply-To: <383596@nixpkgs.nixlore.dev>
References: <383596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383596#issuecomment-2673766015
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sqlite is a build-time dependency since https://github.com/denoland/deno/pull/27308/files#diff-37168a72c704c24b841e6e353cb1ddf613504a471178c5a52915ae53191e1f91.

Adding `sqlite.dev` to `buildInputs` fixes the above error for me, but it still fails at the linking phase. Which led me to the librusty_v8 version, you haven't updated that to the required version of this Deno release.
I tried running the update script manually, but ran into https://github.com/msteen/nix-prefetch/issues/51 and none of the workarounds work for me. @06kellyjac has this update script ever worked or is it my system?
