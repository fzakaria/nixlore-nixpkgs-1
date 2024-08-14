From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] root: 6.32.02 -> 6.32.04
Date: Wed, 14 Aug 2024 20:08:06 +0000
Message-ID: <334647.c2289778602@nixpkgs.nixlore.dev>
In-Reply-To: <334647@nixpkgs.nixlore.dev>
References: <334647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334647#issuecomment-2289778602
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @veprbl, that's a great suggestion, thanks a lot! It works just as well as my proposal with the `useRoofit` and `useTmva` input. Very very nice! Like this, I can use a nix enviroment with a RooFit-less ROOT build as a base for RooFit developments without compiling all the rest of ROOT.

That will also be a big help for students that don't have a laptop powerful enough to build all of ROOT.

One thing I'm still trying to figure out, and maybe you have an idea too: what if I have the artifacts from `root.overrideAttrs (old: { cmakeFlags = old.cmakeFlags ++ [ "-Droofit=OFF" ]; })`, can I transfer is also to a different machine without rebuilding ROOT?

Anyway feel free to ignore this question, it's more important to get this patch release into unstable because I have some users that require the fixes in their nix environments :slightly_smiling_face:
