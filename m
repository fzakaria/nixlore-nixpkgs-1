From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: fix eval and let ci check that it still evals
Date: Wed, 20 Aug 2025 06:21:15 +0000
Message-ID: <406555.c3204349133@nixpkgs.nixlore.dev>
In-Reply-To: <406555@nixpkgs.nixlore.dev>
References: <406555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406555#issuecomment-3204349133
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, more importantly: `null` will not propagate either. So there will be some packages that will be tried to be build on an OCaml version where a dependency is not available. Those will fail with errors, where they should have already been stopped at Eval time.
