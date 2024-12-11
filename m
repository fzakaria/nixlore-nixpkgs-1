From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel_7: Inconsistent behavior between `nix-shell` and `nix develop`
Date: Wed, 11 Dec 2024 06:09:26 +0000
Message-ID: <359895.c2533722777@nixpkgs.nixlore.dev>
In-Reply-To: <359895@nixpkgs.nixlore.dev>
References: <359895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359895#issuecomment-2533722777
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch might break remote building, caching and reproducibility if the output of binaries you invoke changes based on the environment variables.

I think in general using bazel from nix outside of `buildBazelPackage` doesn't work very well.
