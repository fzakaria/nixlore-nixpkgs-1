From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Thu, 16 Jan 2025 09:44:05 +0000
Message-ID: <373563.rc1918140176@nixpkgs.nixlore.dev>
In-Reply-To: <373563.rc1918129275@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.rc1918129275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1918140176
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ckzg/default.nix b/pkgs/development/python-modules/ckzg/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  fetchFromGitHub,
> +  clang,
> +  buildPythonPackage,
> +  python,
> +  pythonOlder,
> +  pyyaml,
> +  blst,
> +  setuptools,

Basically, the order in which the different inputs are used in the derivation.
So, for this file, `buildPythonProject` is used first (line 13), then `fetchFromGitHub` (line 18) etc.
