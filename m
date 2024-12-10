From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: 1.0.26 -> 1.0.27
Date: Tue, 10 Dec 2024 07:16:45 +0000
Message-ID: <362634.r2491235304@nixpkgs.nixlore.dev>
In-Reply-To: <362634@nixpkgs.nixlore.dev>
References: <362634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362634#pullrequestreview-2491235304
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sure, two things:
1. You can use the newly introduced `tag = "v${version}` syntax instead of `rev = "refs/tags/v${version}"` in `fetchFromGitHub`. The hash will not be impacted.
2. You can drop the vendored `Cargo.lock` (`git rm pkgs/by-name/go/golem/Cargo.lock`) and replace the `cargoLock = section` with
  ```nix
  useFetchCargoVendor = true;
  cargoHash = "...";
  ```
