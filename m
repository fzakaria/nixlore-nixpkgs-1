From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] make-derivation.nix: lib.warn if drv.__spliced missing
Date: Tue, 24 Oct 2023 07:40:36 +0000
Message-ID: <263082.c1776685453@nixpkgs.nixlore.dev>
In-Reply-To: <263082@nixpkgs.nixlore.dev>
References: <263082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082#issuecomment-1776685453
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Befofe merge there should be a way to fix the warning.

We should find out a way to splice or work around the lack of splicing when a function that returns derivation(s) is used (without adding it to be reachable from top-level).

Maybe a callPackage like func which internally calls with the various sets callPackage's, but a issue would still be what the user passes if it was not already spliced (eg overrideAttrs was used).


> always succeeds when the __spliced attribute is missing even if it should be there 

Explicitly used sets like buildPackages won't have a __spliced in packages
