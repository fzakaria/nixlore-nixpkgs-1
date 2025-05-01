From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.fetchCargoVendor: refactor, support non-crates.io registries
Date: Thu, 01 May 2025 00:42:12 +0000
Message-ID: <399775.c2843810304@nixpkgs.nixlore.dev>
In-Reply-To: <399775@nixpkgs.nixlore.dev>
References: <399775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399775#issuecomment-2843810304
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > does cargo vendor even support other registries?
> 
> It does. I'm using it as a workaround right now (custom `cargoDeps` override).

Since `cargo vendor` supports auth, even if not 100% guaranteed to be stable, IMO it's the best solution.
But this takes us back to the question of whether all people who need custom registries should roll their own `cargo vendor`-based logic, or if there should be a basic nixpkgs implementation.

As for `fetchCargoVendor`, I myself do not wish to implement the cargo registry authorization API logic in it.
