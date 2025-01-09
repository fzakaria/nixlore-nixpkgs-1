From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Restructure package for easier extension
Date: Thu, 09 Jan 2025 14:47:18 +0000
Message-ID: <287852.c2580452846@nixpkgs.nixlore.dev>
In-Reply-To: <287852@nixpkgs.nixlore.dev>
References: <287852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287852#issuecomment-2580452846
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, the design shall help to make them easier to discover. Compare it to Texlive packages, where the simplest ones also do not depend on the TeX compiler but just provide a set of source files to be used by the end-user of the Texlive distribution. This is just a consequence of languages (like Factor or TeX) that have no notion of pre-compiled libraries but compile everything from source at the very end.

Additionally, Factor (in contrast to TeX) might add such a notion (like Python or Haskell) and then we don't need to change the package organisation again.

EDIT:
Factor vocabularies (like Texlive packages) are not meant to be used by end-users but are there to compile a Factor environment with the right set of vocabularies available (just like in the Texlive case). So, it might be additionally confusing to put them under `pkgs/by-name`, where they are of no immediate use.
