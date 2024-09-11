From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gforth: override swig, not swig3
Date: Wed, 11 Sep 2024 21:34:05 +0000
Message-ID: <341230.c2344742232@nixpkgs.nixlore.dev>
In-Reply-To: <341230@nixpkgs.nixlore.dev>
References: <341230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341230#issuecomment-2344742232
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I’m wondering if the better approach wouldn’t be to get rid of the old LLDBs (cc @RossComputerGuy), and then just move `pkgs/development/tools/misc/swig/3.x.nix` into the Gforth directory and specialize it to this version. Though if we think the SWIG derivation will continue being compatible with this old version going forward this could be fine too, especially since the 3.x and 4.x derivations are pretty duplicated currently.

I don't mind the current overriding - swig seems fairly stable and this seems a bit cleaner than copying it over, and this one package does not really deserve a swig refactoring. (The weird `pcre2 = pcre` can just be solved by renaming the variable in `swig4` if we care.)
