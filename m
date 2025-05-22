From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 22 May 2025 22:02:17 +0000
Message-ID: <402019.rc2103458478@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.a59f0a67a356@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.a59f0a67a356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2103458478
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11-mkdoc/default.nix b/pkgs/development/python-modules/pybind11-mkdoc/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "42fbf377824185e255b06d68fa70f4efcd569e2d";
> +    hash = "sha256-rXcJkOrxOGr1Ou+BuQYZzJTw8BV3h71/uYkpnMbP3Q0=";
> +  };
> +
> +  nativeBuildInputs = [ flit-core ];
> +  propagatedBuildInputs = [
> +    python.pkgs.docutils
> +    python.pkgs.libclang

Use this so that `.override` works:
```suggestion
  fetchFromGitHub,
  buildPythonPackage,
  flit-core,
  docutils,
  libclang,
  clang,
}:

buildPythonPackage rec {
  pname = "pybind11_mkdoc";
  version = "0-unstable-2023-02-08";

  src = fetchFromGitHub {
    owner = "pybind";
    repo = "pybind11_mkdoc";
    rev = "42fbf377824185e255b06d68fa70f4efcd569e2d";
    hash = "sha256-rXcJkOrxOGr1Ou+BuQYZzJTw8BV3h71/uYkpnMbP3Q0=";
  };

  nativeBuildInputs = [ flit-core ];
  propagatedBuildInputs = [
    docutils
    libclang
```
