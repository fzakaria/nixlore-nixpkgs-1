From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildDenoPackage: init
Date: Fri, 11 Jul 2025 22:30:32 +0000
Message-ID: <419255.c3064073763@nixpkgs.nixlore.dev>
In-Reply-To: <419255@nixpkgs.nixlore.dev>
References: <419255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419255#issuecomment-3064073763
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That functionality is primarily there for out‐of‐tree users. In Nixpkgs, it requires vendoring lock files which we prefer to do unless necessary. Outside of Nixpkgs, it’s convenient to use in a development environment for a package, because the lock file is right there, and also you can use it with external sources if you want since IFD is not forbidden by default outside of Nixpkgs.

IFD is banned in Nixpkgs because the build blocks the entire single‐threaded evaluation, which as you can imagine would scale very poorly on the distributed Hydra cluster that handles six digits of packages. It also makes the derivation graph dynamic: you do not know what derivations a derivation depends on without a potentially unbounded amount of building and fetching.
