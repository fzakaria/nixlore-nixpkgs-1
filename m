From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC stdenv broken when cross-compiling to same system and `depsBuildBuild` contains `buildPackages.stdenv.cc`
Date: Fri, 03 Nov 2023 06:45:06 +0000
Message-ID: <265121.c1791954322@nixpkgs.nixlore.dev>
In-Reply-To: <265121@nixpkgs.nixlore.dev>
References: <265121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265121#issuecomment-1791954322
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I have a package that is configured with `depsBuildBuild = [ buildPackages.stdenv.cc ]`,

Don't do that.  `buildPackages.stdenv.cc` is unspliced.  That's the real problem.

Once #265121 is merged you'll get a warning when you do stuff like this so it will be less confusing.  The problem is that right now we don't just do the wrong thing, we *silently* do the wrong thing.
