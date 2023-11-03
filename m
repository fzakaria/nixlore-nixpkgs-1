From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC stdenv broken when cross-compiling to same system and `depsBuildBuild` contains `buildPackages.stdenv.cc`
Date: Fri, 03 Nov 2023 17:30:07 +0000
Message-ID: <265121.c1792855836@nixpkgs.nixlore.dev>
In-Reply-To: <265121@nixpkgs.nixlore.dev>
References: <265121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265121#issuecomment-1792855836
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't do that.  `buildPackages.stdenv.cc` is unspliced. That's the real problem.

I'm not doing it, packages I'm trying to use are doing it (such as ncurses). Also this approach is [documented in the manual](https://nixos.org/manual/nixpkgs/stable/#cross-qa-build-c-program-in-build-environment).

Regarding 1c85a4c0272e2c4a63f82813953642abc5cdc37c, won't setting `depsBuildBuild = [ stdenv ];` be equivalent to `depsBuildBuild = [ pkgsBuildBuild.stdenv ]`? The splicing stuff doesn't have any special-case for `stdenv` so it's going to get the offset wrong. As near as I can tell, `depsBuildBuild = [ buildPackages.stdenv.cc ]` is perfectly correct, because `buildPackages.stdenv.cc` is the compiler used to build things in `buildPackages`, and derivations are doing this when they need to build something that they then invoke as part of the build process. If what they're building actually cares about the target config then invoking `pkgsBuildBuild.stdenv.cc` will be wrong as it will use the build platform as its target.

Incidentally, you kept linking this issue instead of the PR you're talking about that adds warnings.
