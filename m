From: "dustyhorizon" <dustyhorizon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring all packaging layers into a single fixpoint
Date: Thu, 26 Sep 2024 13:52:19 +0000
Message-ID: <273815.c2377041460@nixpkgs.nixlore.dev>
In-Reply-To: <273815@nixpkgs.nixlore.dev>
References: <273815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273815#issuecomment-2377041460
X-GitHub-Login: dustyhorizon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really keen to have this implemented, I am maintaining my own internal overlays and set of packages which bears several similarities to `nixpkgs`. 

For python (`python3Packages`) it seems that there are some mechanisms to properly derive to a fixed point; an (inaccurate) example would be me "overriding" a python dependency via `python3Packages.overrideScope ...` and that this overridden dependency seem to be properly resolved in an arbitarily nested python dependency's propagatedBuildInput.

However, I cannot say the same for ocaml (`ocamlPackages`), doing the same `ocamlPackages.overrideScope ...` trick does not properly propagate the overridden package, resulting in a bunch of lines of `Conflicting ocaml packages detected`.

I am looking forward having a standardized overriding mechanism which I am confident in knowing that any overrides will get properly propagated into dependencies (of dependencies of dependencies ...).
