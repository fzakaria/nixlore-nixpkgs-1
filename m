From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jenkins-job-builder: fix build
Date: Mon, 09 Dec 2024 17:33:54 +0000
Message-ID: <363535.rc1876401257@nixpkgs.nixlore.dev>
In-Reply-To: <363535.patch.34c32eed05d7@nixpkgs.nixlore.dev>
References: <363535@nixpkgs.nixlore.dev> <363535.patch.34c32eed05d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363535#discussion_r1876401257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstackdocstheme/default.nix b/pkgs/development/python-modules/openstackdocstheme/default.nix
> @@ -29,6 +27,7 @@ buildPythonPackage rec {
>    build-system = [ setuptools ];
>  
>    dependencies = [
> +    distutils

This is wrong. distutils should go to pbr like I did in #362467 because openstackdocstheme has no direct dependency on it and this likely also fixes other packages which I didn't explicitly tested https://github.com/search?q=repo%3Aopenstack%2Fopenstackdocstheme%20distutils%20&type=code
