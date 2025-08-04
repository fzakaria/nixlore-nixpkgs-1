From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau-beta: init at 0.1.564
Date: Mon, 04 Aug 2025 17:53:29 +0000
Message-ID: <425527.c3151818143@nixpkgs.nixlore.dev>
In-Reply-To: <425527@nixpkgs.nixlore.dev>
References: <425527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425527#issuecomment-3151818143
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nixos/dotnet is it possible to make it build on Darwin with `sandbox=true`? (is it even necessary?)

<del>I asked a friend for their Mac to try and build the package on `darwin-aarch64`. The errors were admittedly unknown to me (claimed the derivation provided a sandbox profile, which was incompatible with `sanbox = true`), but turns out it was a red herring.</del>

<del>The issue was with the `postPatch` phase, which also became redundant in the beta versions of this package. Removing it had allowed for successful builds with sandboxing on.</del>

UPD: doesn't look like it solved the problem yet, hm. Guess time to look at it again...
