From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymodbustcp: init at 0.3.0
Date: Sat, 12 Jul 2025 09:37:18 +0000
Message-ID: <424357.rc2202473977@nixpkgs.nixlore.dev>
In-Reply-To: <424357.rc2202392902@nixpkgs.nixlore.dev>
References: <424357@nixpkgs.nixlore.dev> <424357.rc2202392902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424357#discussion_r2202473977
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymodbustcp/default.nix b/pkgs/development/python-modules/pymodbustcp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  fetchFromGitHub,
> +  pythonOlder,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyModbusTCP";
> +  version = "0.3.0";
> +  format = "setuptools";

Ah, found the solution: add `build-system = [ setuptools ];`. Example: https://github.com/NixOS/nixpkgs/pull/424370/files#diff-e3bd1730278cab72cd197c1fef1b29003f8dd7edc6c075828f1e4d65fa072afc
