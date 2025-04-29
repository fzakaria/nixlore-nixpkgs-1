From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm.fetchDeps: allow overriding the pnpm version
Date: Tue, 29 Apr 2025 11:18:46 +0000
Message-ID: <402770.c2838439275@nixpkgs.nixlore.dev>
In-Reply-To: <402770@nixpkgs.nixlore.dev>
References: <402770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402770#issuecomment-2838439275
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe there's a better way to make pnpm work with cross-compilation while keeping a referencing the finalPackage?

finalPackage just doesn't work with splicing as far as I know. Unless you introduce the concept of a "finalPackageOnBuild" or something similar.
And yes the pattern enabled by this PR breaks cross-compilation again, unless you pass in a buildPackages.pnpm with your override.

I think the better solution would be a separate `fetchPnpmDeps` derivation that uses pnpm, similar to fetchCargoVendor.
With convenient aliases for `fetchPnpm9Deps`, `fetchPnpm10Deps`, ...
This could be considered after 25.05 branched off.
