From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cosmic: a way to exclude packages
Date: Sat, 19 Apr 2025 15:33:51 +0000
Message-ID: <399993.c2816754847@nixpkgs.nixlore.dev>
In-Reply-To: <399993@nixpkgs.nixlore.dev>
References: <399993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399993#issuecomment-2816754847
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are issues that Lily has encountered like if `cosmic-files` is not in `PATH`, the session fails to initialize properly (not sure about the probability of failure) (https://github.com/lilyinstarlight/nixos-cosmic/pull/396). That's why we aren't yet allowing users to remove any of the cosmic packages.

We only recently added NixOS tests. And even then, I haven't yet figured out why `aarch64-linux` tests fail with missing OpenGL support but they pass on `x86_64-linux` when OpenGL support is missing.

As of yet, I'm not comfortable dealing with issues caused by the user when they excluded any core package(s).
