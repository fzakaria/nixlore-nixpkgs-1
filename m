From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Tue, 11 Aug 2026 16:23:26 +0000
Message-ID: <420575.c5255858218@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-5255858218
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it's a dedicated output it won't affect closure sizes or substitutions.

True for output closures, but you are bringing a significant portion of your *derivation* closure into the *output closure of your build inputs*, leading the builds to have to (typically) substitute more stuff that's typically not necessary unless you're building from scratch anyway.
This would include stuff like build-only dependencies of build tools that are in your SBOM, or the raw static libraries that are in their own store paths references from the SBOM, but have already been linked and should be forgotten for the purpose of your build.
Normally Nix can omit those unnecessary transitive inputs, but the SBOM could bring them back in.

Whether it does depends how you structure that metadata output. If it only describes the locally relevant components and creates no dependencies on other metadata outputs, you don't suffer from that problem, because Nix is clever enough not to fetch unreferenced outputs.
If you want your metadata output to aggregate the information from, say, `buildInputs`, you will introduce the unnecessary transitive dependencies I just described as direct dependencies on the `metadata` output and all it references.
