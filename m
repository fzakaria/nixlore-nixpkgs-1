From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octoprint.plugins.bgcode: init at 0.2.0
Date: Mon, 17 Mar 2025 07:36:22 +0000
Message-ID: <390591.rc1998103453@nixpkgs.nixlore.dev>
In-Reply-To: <390591.patch.4c8f16320891@nixpkgs.nixlore.dev>
References: <390591@nixpkgs.nixlore.dev> <390591.patch.4c8f16320891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390591#discussion_r1998103453
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybgcode/default.nix b/pkgs/development/python-modules/pybgcode/default.nix
> @@ -0,0 +1,33 @@
> +{boost, cmake, heatshrink, libbgcode, buildPythonPackage, zlib, pybind11, py-build-cmake, pytest, git }:
> +
> +buildPythonPackage {
> +  inherit (libbgcode) version src meta buildInputs;

Technically, buildInputs shouldn't be included here, but cmake wants to find them even when using dymamic linking (PyBGCode_LINK_SYSTEM_LIBBGCODE)
