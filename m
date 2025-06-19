From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.scfg: init at 0.5
Date: Thu, 19 Jun 2025 19:14:10 +0000
Message-ID: <417260.c2988954458@nixpkgs.nixlore.dev>
In-Reply-To: <417260@nixpkgs.nixlore.dev>
References: <417260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417260#issuecomment-2988954458
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe the change for the propogatedBuildInputs is correct. The package fails to build with that suggestion. 

As far as I know, this is how things work:
- `nativeBuildInputs` is for dependencies required at configure/build time
- `buildInputs` is for dependencies required at compile/run time
- `propogatedBuildInputs` is dependencies which are included in a packages `buildInputs` dependencies when consumed by another package and is **generally discouraged** from being used in other parts of Nixpkgs. I assume that also applies here too. For example, if package A and B exist and package B relies on package A to build, the `propogatedBuildInputs` of package A are included in package B's `buildInputs`. Using the propogated inputs is typically discouraged because they muddy up the SOBM for derivations and hide things. I have noticed a gross overuse of them throughout the ocaml derivations.
