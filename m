From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `buildArch` flag to translateLocally for controlling AVX512
Date: Tue, 11 Mar 2025 19:17:41 +0000
Message-ID: <385549.c2715455257@nixpkgs.nixlore.dev>
In-Reply-To: <385549@nixpkgs.nixlore.dev>
References: <385549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385549#issuecomment-2715455257
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly the documentation is still very much lacking in this area..
Either way, what some packages do is this:
```nix
{ 
... 
, enableAvx512 ? stdenv.hostPlatform.avx512Support
... }: ...
```
which allows both to override it manually like in this pr, as well as making it work with the more sophisticated `hostPlatform` elaboration mechanism (which I think currently very few people actually know how to use).
But that means that we can not preserve the current de facto default (to `avx512` enabled), because hydra would build it without.
