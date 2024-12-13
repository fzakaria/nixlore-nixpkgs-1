From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.splunk-sdk: init at 2.1.0
Date: Fri, 13 Dec 2024 02:33:14 +0000
Message-ID: <364328.rc1883163306@nixpkgs.nixlore.dev>
In-Reply-To: <364328.rc1881448969@nixpkgs.nixlore.dev>
References: <364328@nixpkgs.nixlore.dev> <364328.rc1881448969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364328#discussion_r1883163306
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/splunk-sdk/default.nix b/pkgs/development/python-modules/splunk-sdk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "splunk-sdk";
> +  version = "2.1.0";

While `buildPythonPackage` will still fall back to setuptools when neither is present, it's recommend to set `format` or `pyproject` ([preferred](https://github.com/NixOS/nixpkgs/issues/253154))

So technically yes, but I would highly recommend adding `pyproject = true` here regardless
