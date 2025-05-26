From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Add CPE fields to meta
Date: Mon, 26 May 2025 07:13:48 +0000
Message-ID: <409797.c2908788058@nixpkgs.nixlore.dev>
In-Reply-To: <409797@nixpkgs.nixlore.dev>
References: <409797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409797#issuecomment-2908788058
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While PURLs are less specific, they can be derived completely from the information about package sources.

thats not true, take the following examples which are hosted on github.com and requires pkg:github/xxx instead of an tar.gz download. Therefore we need the possibility to specify purl's as well to avoid loosing informations. Workarounds like long-running nixtract to gather meta informations is not an option, as it is a reverse engineering approach.

jq, fetchurl: https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/jq/jq/package.nix#L18
python, fetchurl: https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/development/interpreters/python/cpython/default.nix#L265

the same applies for a ruby gem (rubygems.org) / python lib (pypi) which can get downloaded through github.com as well (pkg:github vs. pkg:pypi / pkg:gems). Some packages just match for "pkg:pypi" and not pkg:github, because SBOM scanners have strict requirements about how to detect new releases (not just tags, tags + releases are mandatory)
