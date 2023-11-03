From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC stdenv broken when cross-compiling to same system and `depsBuildBuild` contains `buildPackages.stdenv.cc`
Date: Fri, 03 Nov 2023 06:47:15 +0000
Message-ID: <265121.c1791955606@nixpkgs.nixlore.dev>
In-Reply-To: <265121@nixpkgs.nixlore.dev>
References: <265121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265121#issuecomment-1791955606
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `buildPackages.stdenv.cc` is unspliced. That's the real problem.

BTW it is not your fault for not noticing this.

The splicing mechanism in nixpkgs is simply batshit-insane.  I've given up on trying to rally support for replacing/removing it, and am settling for adding warnings (e.g. #265121) to all the situations where it does things that are totally unexpected.
