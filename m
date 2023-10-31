From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs_18: fix build with clang 16
Date: Tue, 31 Oct 2023 20:59:51 +0000
Message-ID: <263847.c1788027842@nixpkgs.nixlore.dev>
In-Reply-To: <263847@nixpkgs.nixlore.dev>
References: <263847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263847#issuecomment-1788027842
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > -Wenum-constexpr-conversion errors
> 
> Isn't normally the easiest approach to just avoid such errors by using a `-Wno-error=enum-constexpr-conversion` flag or similar?

It’s (probably) going to be made a hard error in a future version of clang (see llvm/llvm-project#59036). Pinning the version to clang 15 avoids possible future breakage.
