From: "sktrent" <sktrent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.type_eq: Fix build failure due to source tarball change
Date: Fri, 26 Jan 2024 20:15:30 +0000
Message-ID: <284058.c1912635167@nixpkgs.nixlore.dev>
In-Reply-To: <284058@nixpkgs.nixlore.dev>
References: <284058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284058#issuecomment-1912635167
X-GitHub-Login: sktrent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In such a case, best practice is to change the version number, isn’t it?

Yes, that's probably true -- it's a kind of a messy situation:

* I opened https://github.com/ocaml/opam-repository/pull/25121 to get this package into `opam`
* At the same time, I opened https://github.com/NixOS/nixpkgs/pull/283868 to get this package into `nixpkgs`
  * In hindsight, this was my mistake!
* The `nixpkgs` PR was approved and merged
* The `opam` PR was patched by a reviewer, then merged into `opam`
* I needed to update the `type_eq` repo to reflect the changes made during the `opam` release
* This caused `type_eq.opam` to change -- those changes should reflect the `opam-repository` changes, which should still be at version `0.0.1`.
* This PR updates `nixpkgs` with the upstream changes done in the previous step.

What I should have done, was waited for the package to be merged into `opam` _before_ opening the initial `nixpgks` PR.


I think updating the hash here is still correct, because `opam` has this version of source at `0.0.1`. 

-----

Alternatively, I _could_ create two releases -- one for `nixpkgs` at the old revision, and one for `opam` at a newer revision, but both `nixpkgs` and `opam` refer to this package at version `0.0.1` -- it's a little messy.

I've learned my lesson, though!
For OCaml packages (and probably with other packages in `nixpkgs` which are indexed in other package managers), fully release to the native package manager _before_ registering with `nixpkgs`.
