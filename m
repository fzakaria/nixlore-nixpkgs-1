From: "aameen-tulip" <aameen-tulip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unify pkg.override and drv.overrideAttrs
Date: Wed, 24 Aug 2022 15:43:46 +0000
Message-ID: <295039.c1988794168@nixpkgs.nixlore.dev>
In-Reply-To: <295039@nixpkgs.nixlore.dev>
References: <295039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295039#issuecomment-1988794168
X-GitHub-Login: aameen-tulip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was one I've been working on a lot.
This is my prototype, certainly not perfect but I've been refining it a lot over the last month.
It's comprised of two sorts of recursive attrsets, one for an "entry" ( single package or element ) and entry-sets ( like a package-set or scope ). They share a common base `ExtInfo` that is an extensible attrset full of functors.
ExtInfo: https://github.com/aameen-tulip/at-node-nix/blob/292ba02b88e3251e3828c257c1c1ce5dd231fe90/lib/meta.nix#L148
metaEnt: https://github.com/aameen-tulip/at-node-nix/blob/292ba02b88e3251e3828c257c1c1ce5dd231fe90/lib/meta.nix#L390
metaSet: https://github.com/aameen-tulip/at-node-nix/blob/292ba02b88e3251e3828c257c1c1ce5dd231fe90/lib/meta.nix#L478

These are used for my Node.js routines that dynamically generate derivations from various types of Node.js metadata ( `package[-lock].json`, `manifest.json`, etc ).
https://github.com/aameen-tulip/at-node-nix/blob/224bdf7de6556e36f58b351699062726bf6298bf/pkgs/node-pkg-set.nix#L151 ( this is a branch with a slightly older definition of the "meta" constructs; but it illustrates the usage ).

EDIT: I just realized I meant to post this in the other issue: "inconsistent override mechanisms". I can't delete this comment for whatever reason though.
