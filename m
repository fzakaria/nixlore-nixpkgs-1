From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add support for more assemblers in pwntools
Date: Thu, 05 Sep 2024 15:55:08 +0000
Message-ID: <339556.r2283487868@nixpkgs.nixlore.dev>
In-Reply-To: <339556@nixpkgs.nixlore.dev>
References: <339556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339556#pullrequestreview-2283487868
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

pkgsCross is not intended to be used in packages like this.  It's supposed to be a layer above the package set.  (I know there are some other packages that are doing the wrong thing because it was missed in review.)

Generally, the way to do this would be to build support in for just `pkgsBuildTarget.binutils-wrapped`, and then build `buildPackages.pwntools` for whatever architecture you want to work with.
