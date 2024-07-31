From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygatt: drop nose
Date: Wed, 31 Jul 2024 20:05:50 +0000
Message-ID: <330688.rc1699043360@nixpkgs.nixlore.dev>
In-Reply-To: <330688.rc1699012275@nixpkgs.nixlore.dev>
References: <330688@nixpkgs.nixlore.dev> <330688.rc1699012275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330688#discussion_r1699043360
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygatt/default.nix b/pkgs/development/python-modules/pygatt/default.nix
> @@ -2,51 +2,54 @@
> [...]
>    buildPythonPackage,
>    fetchFromGitHub,
> +  fetchpatch2,
>    mock,
> -  nose,
>    pexpect,
>    pyserial,
> +  enum-compat,

We should try to remove the enum-compat dependency, since all Python versions we support have a native enum type.
