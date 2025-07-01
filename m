From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Tue, 01 Jul 2025 11:28:58 +0000
Message-ID: <299542.c3023536818@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#issuecomment-3023536818
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. At least `setPackage` tries its best for all that, but regardless of this PR, we'll have to accept that either
- `pkg.tests.nixos` is a bit of a lie and doesn't support `(pkg.override* foo).tests.nixos` at all on non-Linux platforms,
- or all packages need to only add NixOS tests in an `// optionalAttrs hostPlatform.isLinux`

The latter is more correct, manages expectations better, doesn't lead to subtle impossibilities, and keeps our "infra code" simpler, but it does burden the package authors and the `nixosTests.<...>` and `pkg.tests` users a bit.
