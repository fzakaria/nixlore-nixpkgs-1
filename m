From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 16 Sep 2025 21:17:22 +0000
Message-ID: <421125.c3300383143@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3300383143
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are also language ecosystems where dependency information is hidden from Nix. These include Rust (via `fetchCargoVendor`) and Node (via `fetchNpmDeps`), which built vendor directories as FODs. Is not knowing that a package has a vulnerable dependency an issue?

It would also considerably increase the download size of the nixpkgs tarball. Given the efforts to remove lockfiles, that seems like the wrong direction. I suggested on Matrix making the attribute a derivation. Language ecosystem FODs could then provide a function to generate appropriate SBOM/pURL/whatever information that can be consumed.

No, it won’t be as convenient as consuming something from Nix, but it’s not possible to know all of the dependencies of a package from Nix, so doing it in Nix is the wrong place anyway if the goal is to have accurate information on the packages in your closure. I also assume for vulnerability reporting you want to report on build-time dependencies as well (e.g., in case a `nativeBuildInput` uses a compromised dependency that injects malware into the output).
