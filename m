From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antifennel: init at 0.3.1
Date: Thu, 12 Jun 2025 06:52:39 +0000
Message-ID: <411023.rc2141856023@nixpkgs.nixlore.dev>
In-Reply-To: <411023.rc2141822244@nixpkgs.nixlore.dev>
References: <411023@nixpkgs.nixlore.dev> <411023.rc2141822244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411023#discussion_r2141856023
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antifennel/package.nix b/pkgs/by-name/an/antifennel/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "0.3.1-unstable-2024-09-25";
> +  src = fetchFromSourcehut {
> +    owner = "~technomancy";
> +    repo = "antifennel";
> +    rev = "76b02c0252cfc8e2a56edea381f7f682b598ac37";
> +    hash = "sha256-6gt89ZNm91JrQo/4/0CQLpkc4xux5OGQWg87cju4vCQ=";
> +  };
> +  nativeBuildInputs = [ pandoc ];

in its makefile it uses it to gen docs.

Either I needed to patch out that part of the makefile with a git patch, or include pandoc.

Short answer is that it was throwing an error until I installed pandoc so I did.

`nativeBuildInputs` is not available at runtime, so it should not impact those who are downloading from a cache I don't think?

And I feel editing the makefile via git patch and removing steps enough to remove the dependency would be much more error prone. So I went with the option of putting it in `nativeBuildInputs`

---

In the makefile the step `antifennel.1` which generates docs depends on `pandoc`, and the `install` step depends on `antifennel.1`, and then does a cp command on the result of the `antifennel.1` without checking for existence first or completion of the step, which would then cause a build failure if the `install` step were ran without first running the `antifennel.1` step.

So it would not be as simple as calling a different make command, or even removing just a single step via git patch, so I deemed it too complex to submit that way and just included it.
