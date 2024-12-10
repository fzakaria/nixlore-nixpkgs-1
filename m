From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cardimpose: init at 0.2.1
Date: Tue, 10 Dec 2024 13:23:40 +0000
Message-ID: <363750.rc1878088164@nixpkgs.nixlore.dev>
In-Reply-To: <363750.rc1877289401@nixpkgs.nixlore.dev>
References: <363750@nixpkgs.nixlore.dev> <363750.rc1877289401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363750#discussion_r1878088164
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cardimpose/default.nix b/pkgs/development/python-modules/cardimpose/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  fetchPypi,
> +  setuptools,
> +  pymupdf,
> +}:
> +buildPythonPackage rec {
> +  pname = "cardimpose";
> +  version = "0.2.1";
> +  pyproject = true;

Based on https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-parameters I had the impression `pyproject = true` should be set on all Python packages even if they're only using setup.py. Given that, I'd be inclined to leave as-is, although I'm far from an expert on either Python or Nix packaging, so if it's going to block merging this I'm happy to make the change.
