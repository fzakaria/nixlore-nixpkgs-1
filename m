From: "tamara-schmitz" <tamara-schmitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-conduit: 0.6.0 -> 0.7.0
Date: Wed, 01 May 2024 05:39:14 +0000
Message-ID: <306801.c2088009018@nixpkgs.nixlore.dev>
In-Reply-To: <306801@nixpkgs.nixlore.dev>
References: <306801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306801#issuecomment-2088009018
X-GitHub-Login: tamara-schmitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also your commit does not appear to be based on f7709cf1b33a050044bde96d66d22f8472fd080c which explicitly sets the rocksdb version to 8.3.

The build error that I saw comes from the Rocksdb version being too old. The Flake in the Conduit repo uses version 9.1.1 and there was a version bump of RocksDB right before the v.0.7.0 release:

https://gitlab.com/famedly/conduit/-/commit/61cb186b5b3e245f05928c54456489ca465c3437

So RocksDB needs to be updated as a dependency.
