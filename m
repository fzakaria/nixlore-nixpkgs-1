From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Mon, 20 May 2024 16:53:01 +0000
Message-ID: <296769.c2120830262@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#issuecomment-2120830262
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're applying a solution you've thought of for S.O.S. here, but prematurely. My understanding of that concept is that it operates at the package _set_ level, unlike this PR.
Once packages consist of a single fixpoint, it will be easy to "open them up" and let them be specified as a single function instead of a file that also ties the knot. I can (vaguely) see how that could then enable simplifications at the package _set_ level.

So I'd be happy to replace `callPackage` at that point, but until then, this has to work with the existing large-scale infrastructure of Nixpkgs, and since RFC 140, that basically also means hooking into `callPackage` somehow. If it wasn't for that, I'd be happy to sidestep `callPackage`, and avoid the `{ mkPackageWithDeps, layers }: mkPackageWithDeps` opening. The purpose of that is just to integrate with Nixpkgs how it works today, selecting a package producing helper just like packages now pick `stdenv.mkDerivation` or a language-specific one. When the single fixpoint approach is adopted, this decision is reduced to a selection of layers instead of a choice of function, and we'll be able to remove all those openings and let the packages just be a function for the single package fixpoint.
