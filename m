From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.web3: 6.5.0 -> 7.2.0
Date: Tue, 14 Jan 2025 12:51:39 +0000
Message-ID: <373563.rc1914763184@nixpkgs.nixlore.dev>
In-Reply-To: <373563.patch.8b7dd9cdd94f@nixpkgs.nixlore.dev>
References: <373563@nixpkgs.nixlore.dev> <373563.patch.8b7dd9cdd94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373563#discussion_r1914763184
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ckzg/default.nix b/pkgs/development/python-modules/ckzg/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pythonOlder,
> +  pyyaml,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "ckzg";
> +  version = "2.0.1";

```suggestion
  version = "2.0.1";
  pyproject = true;
```

All python packages should be built using a PEP517 builder, and that enables that. Requires setting up `build-system`, which you already did.
