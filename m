From: "dr460nf1r3" <dr460nf1r3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firedragon: init at 11.20.0-1
Date: Sun, 04 Aug 2024 14:59:31 +0000
Message-ID: <332242.c2267572454@nixpkgs.nixlore.dev>
In-Reply-To: <332242@nixpkgs.nixlore.dev>
References: <332242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332242#issuecomment-2267572454
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~~
- Attribute `pkgs.firedragon-unwrapped` is a new top-level package using `pkgs.callPackage ./pkgs/applications/networking/browsers/firedragon { /* ... */ }`.
  Please define it in pkgs/by-name/fi/firedragon-unwrapped/package.nix instead.
  See `pkgs/by-name/README.md` for more details.
  Since the second `callPackage` argument is `{ }`, no manual `callPackage` in pkgs/top-level/all-packages.nix is needed anymore.

This PR introduces additional instances of discouraged patterns as listed above. Merging is discouraged but would not break the base branch.
To run locally: ./maintainers/scripts/check-by-name.sh master https://github.com/NixOS/nixpkgs.git
~~~

Doing it as outlined makes the entire build fail horribly like that: [log](https://bin.garudalinux.org/?f17768a1cc4e5db2#3V2sMTPhq5tCMtHfbsPrtPhrog6HtdftStaDnPU7JrTA).
