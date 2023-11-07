From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wsjtx, js8call: unvendor hamlib
Date: Tue, 07 Nov 2023 22:23:05 +0000
Message-ID: <265897.c1800285851@nixpkgs.nixlore.dev>
In-Reply-To: <265897@nixpkgs.nixlore.dev>
References: <265897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265897#issuecomment-1800285851
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lasandell Thanks for the feedback :)

> Think you may want to add `-wsjtx` to the `pname` or `version`

:+1: Added to the version

> Only question I would have is whether it would be better to implement hamlib/wsjtx.nix in terms of (import ./4.nix).overrideAttrs { ... } for reuse

Agree that this might make things more brittle. The main hamlib package builds from a tarball and doesn't need stuff like autoreconfHook, whereas we don't have that for the fork. There is also a difference in the version of libusb that is required, so it probably makes sense to keep them separate.

@dotemup Glad we are making some progress!

> The one thing that is odd is in the hamlib-wsjtx the 4.3.1 version is called for from the SF repo, the superbuild tarball for 2.6.1 seems to have 4.5.4 if I'm not mistaken.

Yes, it's not clear where the wsjtx superbuild is getting that from. I've reached out to the wsjtx-devel list to see if there is a more up-to-date repo we can pull from.
