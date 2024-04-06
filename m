From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devcontainer: init at 0.58.0
Date: Sat, 06 Apr 2024 12:38:55 +0000
Message-ID: <301313.rc1554580872@nixpkgs.nixlore.dev>
In-Reply-To: <301313.rc1554530258@nixpkgs.nixlore.dev>
References: <301313@nixpkgs.nixlore.dev> <301313.rc1554530258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301313#discussion_r1554580872
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devcontainer/package.nix b/pkgs/by-name/de/devcontainer/package.nix
> @@ -0,0 +1,58 @@
> +{ lib, stdenv, fetchYarnDeps, fixup_yarn_lock, fetchFromGitHub, prefetch-yarn-deps, nodejs, python3, makeWrapper, git, docker, yarn, docker-compose }:

Hmm, now that [RFC 0166](https://github.com/NixOS/rfcs/blob/master/rfcs/0166-nix-formatting.md) is merged, should it maybe use the new style?

```nix
{
  lib,
  stdenv,
  fetchYarnDeps,
  fixup_yarn_lock,
  fetchFromGitHub,
  prefetch-yarn-deps,
  nodejs,
  python3,
  makeWrapper,
  git,
  docker,
  yarn,
  docker-compose
}:
```

I suspect this could be mildly controversial but I'm a big believer in the "nobody's favorite is everybody's favorite" philosophy for formatting, and I am already seeing a lot of new PRs that are formatted using the new RFC format, especially now that `nixpkgs#nixfmt-rfc-style` is available to automate things.

This may be an unimportant since there is a dedicated team that will try to handle enforcing formatting in Nixpkgs in the near future, but using the RFC style now might reduce churn on new packages.
