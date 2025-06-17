From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diagrams: fix add missing pngs
Date: Tue, 17 Jun 2025 15:51:37 +0000
Message-ID: <417585.rc2152618764@nixpkgs.nixlore.dev>
In-Reply-To: <417585.rc2152608308@nixpkgs.nixlore.dev>
References: <417585@nixpkgs.nixlore.dev> <417585.rc2152608308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417585#discussion_r2152618764
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diagrams/default.nix b/pkgs/development/python-modules/diagrams/default.nix
> @@ -34,6 +34,12 @@ buildPythonPackage rec {
>        url = "https://github.com/mingrammer/diagrams/commit/59b84698b142f5a0998ee9e395df717a1b77e9b2.patch";
>        hash = "sha256-/zV5X4qgHJs+KO9gHyu6LqQ3hB8Zx+BzOFo7K1vQK78=";
>      })
> +    # Fix poetry include, https://github.com/mingrammer/diagrams/pull/1128
> +    (fetchpatch {

> In the following cases, a .patch file should be added to Nixpkgs repository, instead of retrieved:
>
> solves problems unique to packaging in Nixpkgs
> cannot be fetched easily
> has a high chance to disappear in the future due to unstable or unreliable URLs

None of these apply to this situation.

1. The problem is not unique to Nixpkgs. The brokenness happens for the Wheel output from recent versions of poetry.
2. It is easy to fetch from the commit upstream, and another such patch is already in this recipe.
3. The patch URL is not going to change.
