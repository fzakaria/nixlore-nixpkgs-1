From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildBazelPackage: fetchAttrs: ${name}-deps.tar.gz is platform-dependent
Date: Fri, 16 Feb 2024 11:38:27 +0000
Message-ID: <289016.c1948233468@nixpkgs.nixlore.dev>
In-Reply-To: <289016@nixpkgs.nixlore.dev>
References: <289016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289016#issuecomment-1948233468
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting rid of the multiple hashes definitely seems attractive. As long as there are binary native dependencies being pulled in, I'm not sure what would be a reasonably generic way of solving this, though.

Personally, I tend to a somewhat different perspective, preferring to track down these dependencies and to replace them by Nix packages integrated using `--override_repository`. This also due to provenance considerations. Of course, this means more work than just letting `bazel` fetch what it wants. Maybe there are scenarios like large external dependency repositories where a mechanism similar to `hackage2nix` could be built, somewhat automating the generation of the Nix packages to override with.

If the binary native dependencies are here to stay, maybe there is a way to enumerate supported configurations and iterate through them?

How is the situation when cross-compiling? Does `buildBazelPackage` support fetching dependencies for arbitrary target platforms?
