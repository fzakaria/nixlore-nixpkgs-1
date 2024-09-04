From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't override rust toolchain since #319153
Date: Wed, 04 Sep 2024 18:12:38 +0000
Message-ID: <326112.c2329693108@nixpkgs.nixlore.dev>
In-Reply-To: <326112@nixpkgs.nixlore.dev>
References: <326112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326112#issuecomment-2329693108
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bouk One problem with your reproducer is that it uses the `lib.makeOverridable` for `buildRustCrate` which takes an arg called `rust` not `rustc`. I think that still wouldn't have solved it. I made some changes in the PR that would allow passing a custom toolchain via the `lib.makeOverridable` but also using `buildRustCrate.override`. I did some refactoring to get rid of the `rustc'` and `cargo'` variables.
