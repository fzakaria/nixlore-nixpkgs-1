From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/passthru: improve sanctioned use of installCheckPhase
Date: Tue, 11 Jun 2024 16:46:25 +0000
Message-ID: <319087.rc1635197201@nixpkgs.nixlore.dev>
In-Reply-To: <319087.patch.cf39d24e8afc@nixpkgs.nixlore.dev>
References: <319087@nixpkgs.nixlore.dev> <319087.patch.cf39d24e8afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319087#discussion_r1635197201
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/passthru.chapter.md b/doc/stdenv/passthru.chapter.md
> @@ -104,9 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>  However, tests that are non-trivial will better fit into `passthru.tests` because they:
>  
> -- Access the package as consumers would, independently from the environment in which it was built
> +- Access the package as consumers would, e.g. the environment setup up the way `mkDerivation` or `environment.systemPackages` would.

Not to defend the existing text (I see an argument it's leaving too much to the imagination), but the rephrased clause this adds feels incomplete and I'm not sure what it's trying to clarify.

In case it helps, I'm just going to unpack the distinctions I read the existing text as trying to make:

Since they are separate derivations, `passthru.tests` depend on the package under test just like any other consumer of the package would. This separation ensures these tests depend on actual derivation outputs and are not affected by temporary state in the build sandbox.
