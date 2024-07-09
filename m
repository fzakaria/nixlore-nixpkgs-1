From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pcsx2: rework
Date: Tue, 09 Jul 2024 01:22:39 +0000
Message-ID: <325562.c2216013299@nixpkgs.nixlore.dev>
In-Reply-To: <325562@nixpkgs.nixlore.dev>
References: <325562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325562#issuecomment-2216013299
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@afh 

> In my mind a package is a piece of software that can be installed, regardless of whether from source or from binary.

Yes, let's pick this definition.

> This PR seems to suggest that nixpkgs differentiates between source builds and binary installs. 

The difference is more pronounced. This is a similar situation from vlc vs vlc-bin:

- bin: https://github.com/NixOS/nixpkgs/pull/291405
- src: https://github.com/NixOS/nixpkgs/pull/209086

Both packages follow completely distinct methods of deployment:

One is binary-only, MacOS-only, can't be customized and merely repacked.
The other is effectively deployed from sources, and albeit being Linux-only, it can possibly be customized.

Further, it creates an unreasonable coupling.
Suppose the next release of PCSX2 uses new libraries.
The precompiled file can be released almost immediately, while the script to build the source one needs to be revised and updated.
It makes no sense to couple both releases to the same script.
