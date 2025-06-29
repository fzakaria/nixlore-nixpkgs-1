From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_3: add knownVulnerabilities
Date: Sun, 29 Jun 2025 14:42:34 +0000
Message-ID: <420974.rc2173783196@nixpkgs.nixlore.dev>
In-Reply-To: <420974.patch.16660826dac6@nixpkgs.nixlore.dev>
References: <420974@nixpkgs.nixlore.dev> <420974.patch.16660826dac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420974#discussion_r2173783196
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
> @@ -95,16 +96,36 @@ let
> [...]
> +    tarball = import ./make-tarball.nix {
> +      inherit
> +        pkgs
> +        lib-tests
> +        nixpkgs
> +        officialRelease
> +        ;
> +    };

There is a subtle change here in passing `lib-tests`. I imagine someone wants to indeed revert this whole thing after patching... should this change persist, because it's unrelated? If so, it should be a separate commit.
