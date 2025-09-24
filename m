From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fltk14: 1.4.x-2021-12-21 -> 1.4.4, refactor
Date: Wed, 24 Sep 2025 16:43:29 +0000
Message-ID: <401257.c3329822620@nixpkgs.nixlore.dev>
In-Reply-To: <401257@nixpkgs.nixlore.dev>
References: <401257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401257#issuecomment-3329822620
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not aware of the CMake build issues you speak of, FLTK 1.3 and 1.4 both were building and working fine for me. This PR doesn't actually modify FLTK 1.3, it just splits the derivations out since the FLTK 1.4 configuration diverged from FLTK 1.3 enough that I felt it wasn't worth trying to maintain it in a unified way anymore (especially seeing as I'm sure eventually FLTK 1.3 will be dropped, even if not particularly soon.)

(This _does_ technically cause the FLTK 1.3 derivation to be re-evaluated, but it's because I changed a `--replace` to a `--replace-fail`.)
