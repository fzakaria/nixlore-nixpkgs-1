From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dfx: init at 0.27.0
Date: Wed, 11 Jun 2025 01:29:23 +0000
Message-ID: <415275.c2960952818@nixpkgs.nixlore.dev>
In-Reply-To: <415275@nixpkgs.nixlore.dev>
References: <415275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415275#issuecomment-2960952818
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like they are downloading some kind of assets at build time. Don't know if those are reproducible, but if they are we could just make the entire package a FOD, no?

We could parse this file: https://github.com/dfinity/sdk/blob/ae2558460777fba7b8d1fd6b499799ebc611283a/src/dfx/assets/dfx-asset-sources.json but then we'd need to either copy the file to inside the tree or do IFD, both of which aren't desirable.

Don't know what to do here exactly. Maybe these versions requirements aren't so strict (they just seem to be bumping to latest every so often manually https://github.com/dfinity/sdk/blob/master/.github/workflows/update-motoko.yml), so we could patch out the downloading code, and link a couple `fetchFromGitHub`'s to where cargo needs them to be?

All in all, I think it's probably fine to just set an output hash here, since they have their asset deps well-defined with hashes and such. In therory that hash only changes on an update.
