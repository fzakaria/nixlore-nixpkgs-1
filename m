From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opam-publish create_process failed.
Date: Fri, 10 May 2024 11:34:15 +0000
Message-ID: <304372.c2104452208@nixpkgs.nixlore.dev>
In-Reply-To: <304372@nixpkgs.nixlore.dev>
References: <304372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304372#issuecomment-2104452208
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi.

Sorry for the late answer; I was hoping to come immediately with a fix. This is definitely not the intended result. I can reproduce easily.

My current guess is that it is actually a bug in OPAM 2.1, specifically https://github.com/ocaml/opam/issues/5585. This bug has been fixed by https://github.com/ocaml/opam/pull/5606 which made it into OPAM 2.2. However, nixpkgs only provides OPAM 2.1 at the moment. I tried to test this hypothesis quickly by bumping nixpkgs's version of OPAM to 2.2.0-beta2 but it is sadly more complicated than I expected. I might work some more on this (we will need this work at some point anyway) but for now I would say we should just wait for OPAM 2.2 to make it out of beta and into nixpkgs; the problem should hopefully disappear then on its own.
