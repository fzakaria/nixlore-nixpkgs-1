From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Fri, 31 May 2024 15:32:55 +0000
Message-ID: <303849.c2142510826@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2142510826
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the latest push I also fixed some special cases in 1028e73e8428f659f2c462c950355cd221b82107, which were not covered before. For example on x64 linux, you could do `pkgsCross.gnu64.pkgsMusl`. Before my fix (on current master), this would change localSystem to be musl, so it would give you a cross compiler from musl to gnu. After my change it's the other way around - which is what would actually be intended.
