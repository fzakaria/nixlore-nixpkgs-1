From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromaprint: add patch for FFmpeg 7
Date: Sun, 04 Aug 2024 16:33:33 +0000
Message-ID: <331795.c2267599219@nixpkgs.nixlore.dev>
In-Reply-To: <331795@nixpkgs.nixlore.dev>
References: <331795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331795#issuecomment-2267599219
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Emitting Xcode is not really useful for Nix

It was an example that came to my mind at that moment. 
The point is, Meson (and CMake for that matter) work with multiple backends, and are written so that they are independent from the backend (at least in theory).

Further, we do not really know if and when this or that backend can be useful in the future.
And this is not necessarily something tied to Nixpkgs - custom third-party overlays are basically arbitrary code, so Nixpkgs should be flexible enough to accommodate them.

> There are a few CMake edge‐case antipatterns that can make Ninja builds not work properly

It implies two things:

1. Hey, we find a bug! Report CMake upstream!
2. It is yet another reason to not impose a default backend for CMake, the same way we never imposed it over Meson.

> We’re already giving preferential treatment to one output format; it’s just the wrong one, because of historical baggage.

This is a historical baggage CMake respects. Indeed the gmake backend is arguably more tested.

Further, GNU Make comes for free because of our default `stdenv`.
We do not write `nativeBuildInputs = [ cmake make ];` because `make` is already there.
