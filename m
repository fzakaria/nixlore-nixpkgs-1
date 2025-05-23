From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib.meta.availableOn: Return false if pkg parameter is null"
Date: Fri, 23 May 2025 15:27:07 +0000
Message-ID: <410179.c2904811579@nixpkgs.nixlore.dev>
In-Reply-To: <410179@nixpkgs.nixlore.dev>
References: <410179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410179#issuecomment-2904811579
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that stubs can be nicer in some places, but a problem with them is that they don’t catch incorrect uses like `"${pkg}/lib"`, which are frequently wrong when the library is actually provided by the platform. Something that can inertly be in `buildInputs` but doesn’t allow string interpolation or other access can be helpful for that. Previously we set `libGL` to the Darwin framework package, which has been an empty stub since 24.11, but we moved to `null` as part of adding warnings to those. Any one fixed “real” package would be tough to pick for various reasons. But I would be open to a specifically‐assigned “system‐provided” package value that does something to prevent use of its `outPath` and so on. (Just not rushing that through for 25.05!)

In any case, forbidding `null` in `buildInputs` would be a vastly breaking change, both in‐tree and for out‐of‐tree overrides, so I think we would need a very long deprecation period indeed if we wanted to ban it to the point where a `false` response here would be consistent.

(FWIW, `buildInputs` elements can also be nested lists, which is pretty awkward…)
