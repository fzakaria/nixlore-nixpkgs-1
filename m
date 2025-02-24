From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Mon, 24 Feb 2025 01:01:45 +0000
Message-ID: <384099.c2677240926@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2677240926
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to discuss this with the rest of the package maintainers / Nix team. A possible alternative that's worth considering is to add a `nix-cli` alias which represents exactly that part and not the greater interface area that the Nix _implementation_ has, including the "unstable" C++ API and the in progress C API.

I agree *in principle* with the idea of a further alias to distinguish whether you mean CLI or API, but a lot of the packages we are overriding here, besides the ones that are a bug (e.g. chromium depending on nix), are in fact linking to *specifically* the CppNix C++ API, and would also cause problems if you update pkgs.nix to CppNix HEAD or such.

pkgs.nix as it is is *mostly* used to refer to "I want this as a CLI" today in a wide variety of applications, and I think that breaking that convention is just going to cause a whole lot of bugs because I can just see the review comments of "oh you meant nix-cli". Maybe the one that should separated is "cppnix-api" or something like that, since linking to a nix implementation is much much rarer? Either way, we *have to* split the stuff that is depending on `libnix*` and the stuff that just wants a `nix` CLI so that you can override the nix implementation in practice.

From our side we cannot guarantee long term that the CLI doesn't diverge in slight ways from CppNix, and it may be the case that some things *just* using the CLI will need a specific nix implementation in the future (it's easier to say we will not break compat with 2.18 but we are not guaranteeing that long term). However, the current situation of everyone needing a horrible overlay to be able to run a different nix with colmena, nixos-rebuild, nixos-option, without breaking chromium or random stuff that links to `libnix*`, is not tenable either (and it is not great for *y'all* to not be able to test HEAD in production without an equivalent of our horrible overlay, which to my knowledge doesn't exist).

Maybe also useful information to understanding what we are up to in the bigger picture: we ship a nix-eval-jobs and hydra as well, though hydra is not as important for this purpose; more config is acceptable for it. Stuff like nix-fast-build *should* use the nix-eval-jobs that is appropriate to the user's choice of nix implementation, if one is available. The way to replace the nix implementation in nixpkgs *after* we do this splitting of CLI and linking [1] probably has to be a `config` argument [2].

[1]: Splitting CLI and C++/C API is inevitable. it has to happen as a prerequisite but is good even if we don't get this implementation selection shipped
[2]: I know. I know. `config` is really bad. But how else could you do it cleanly without having to ship a literal overlay in nixpkgs itself either?
