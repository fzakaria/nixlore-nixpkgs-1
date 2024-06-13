From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irrd: 4.4.2 -> 4.4.4; fix build
Date: Thu, 13 Jun 2024 08:58:44 +0000
Message-ID: <319522.c2165051786@nixpkgs.nixlore.dev>
In-Reply-To: <319522@nixpkgs.nixlore.dev>
References: <319522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319522#issuecomment-2165051786
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggestions:
* ~~Move package from top-level to `by-name`.~~
* On following [phases order](https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases) (execution order):
  - ~~`postPatch` is out of phases order.~~
  - ~~`pythonRelaxDeps` is either patch phase or configure phase (it edit files), I'd put it in between patch/configure.~~
* Remove nested `with` at meta. [optional]
* commit message: `fix build` should be at body. (I can squash it, in case you don't feel like it.)

Self-promotion:
- Optional: Consider reviewing: https://github.com/NixOS/nixpkgs/pull/319432
(Trying to avoid adding `pythonRelaxDepsHook`, but here is necessary debt. :-)
