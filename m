From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesonlsp: init at 4.2.2
Date: Wed, 20 Dec 2023 17:18:13 +0000
Message-ID: <269042.c1864852113@nixpkgs.nixlore.dev>
In-Reply-To: <269042@nixpkgs.nixlore.dev>
References: <269042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269042#issuecomment-1864852113
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so

1) Swift's package manager caches packages and retrieves these packages from the cache when appropriate
2) Some of the [dependencies](https://github.com/JCWasmx86/Swift-MesonLSP/blob/v3.1.3/Package.swift) of Swift-MesonLSP are not pinned to a specific commit
3) `swift package resolve` doesn't retrieve updates to packages without a pinned commit

That's why I was getting the same hashes. I pruned Swift's package manager's cache with `swift package purge-cache`, and then got the new hashes with `swift package resolve && swiftpm2nix`. Note that I may have retrieved newer versions of some of the dependencies (e.g., hashes for `swift-driver` and `swift-package-manager` are different from yours).

Nixpkgs will cache Swift's packages after this pull request is merged, so this shouldn't be a problem. However, pinning the dependencies to a commit upstream would be beneficial.
