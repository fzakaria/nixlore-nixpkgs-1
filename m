From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Mon, 15 Sep 2025 23:19:53 +0000
Message-ID: <421125.c3294295043@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3294295043
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are also language ecosystems where dependency information is hidden from Nix. These include Rust (via `fetchCargoVendor`) and Node (via `fetchNpmDeps`), which built vendor directories as FODs. Is not knowing that a package has a vulnerable dependency an issue?

A concept I have been thinking of is a new meta attribute called `vendoredDependencies`. It would be a list of attribute sets containing `pname`, `version`, `src`, and `meta`. This would be enough to check things. Though, it would be more maintenance.

Either way, we'd also have problems with pre-built binaries and very large projects like the Flutter Engine and Chromium which vendors literally everything. Though, I think this would be off topic for this PR but still worth mentioning. I'd like to also defer to the security team and see what they think since this is sort of their thing.

Though, I'm glad that there's a bit of an effort to try and catalogue what could be vulnerable. We've got so many packages so if we can just scan all of nixpkgs and find vulnerabilities, that might be beneficial.
