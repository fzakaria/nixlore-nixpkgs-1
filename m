From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: avoid using unspliced dependency
Date: Fri, 03 Nov 2023 21:26:35 +0000
Message-ID: <265162.c1793123791@nixpkgs.nixlore.dev>
In-Reply-To: <265162@nixpkgs.nixlore.dev>
References: <265162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265162#issuecomment-1793123791
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused what you mean by this — are you saying `buildPackages.stdenv.cc` wasn't getting us what we expected?

Correct.

Try changing `buildPackages.stdenv.cc` to `assert buildPackages.stdenv.cc?__spliced; buildPackages.stdenv.cc` and you'll get an assertion.

> Should it just have been `pkgsBuildBuild.stdenv.cc`, since it was in `depsBuildBuild`?

No; you should not use `pkgsFooBar` anywhere in `depsFooBar` (or `buildInputs` or `nativeBuildInputs`) because `pkgsFooBar` are unspliced packages.

See:

- https://github.com/NixOS/nixpkgs/pull/263082

which adds a `lib.warn` when people do this.  I hope to merge that right after 23.11 branch-off.
