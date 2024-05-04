From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: 2.4.1 -> 2.4.2, add maintainer, migrate by-name, add version check
Date: Sat, 04 May 2024 08:01:03 +0000
Message-ID: <308951.rc1589924732@nixpkgs.nixlore.dev>
In-Reply-To: <308951.r2039282768@nixpkgs.nixlore.dev>
References: <308951@nixpkgs.nixlore.dev> <308951.r2039282768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308951#discussion_r1589924732
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -230,6 +230,7 @@ in {
>    couchdb = handleTest ./couchdb.nix {};
>    crabfit = handleTest ./crabfit.nix {};
>    cri-o = handleTestOn ["aarch64-linux" "x86_64-linux"] ./cri-o.nix {};
> +  criterion = handleTestOn ["aarch64-linux" "x86_64-linux"] ./criterion/default.nix {};

The NixOS testing infrastructure isn't meant for these kinds of tests. Try using `checkPhase` within the package itself instead.
