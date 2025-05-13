From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Tue, 13 May 2025 20:10:56 +0000
Message-ID: <406825.rc2087555907@nixpkgs.nixlore.dev>
In-Reply-To: <406825.patch.c5ecf2ed1ed2@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.patch.c5ecf2ed1ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2087555907
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/release-checks.nix b/ci/eval/release-checks.nix
> @@ -0,0 +1,103 @@
> [...]
> +  };
> +
> +  # NOTE: We differ from the original release checks here in that we are
> +  # more strict with regards to attrpath evaluation:
> +  #
> +  # The original release checks evaluates the attrpaths on the same system
> +  # that is evaluated on, but what we do is calculate the attrpaths for *all
> +  # systems* and then evaluate all of those paths on each system.

Aha, reading this after I wrote the other comment. I'm not clear on whether we actually *want* this difference - or whether that was just an artifact of starting to implement this before I did #406266.
