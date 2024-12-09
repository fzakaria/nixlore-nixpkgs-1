From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jenkins-job-builder: fix build
Date: Mon, 09 Dec 2024 17:34:57 +0000
Message-ID: <363535.rc1876404977@nixpkgs.nixlore.dev>
In-Reply-To: <363535.patch.34c32eed05d7@nixpkgs.nixlore.dev>
References: <363535@nixpkgs.nixlore.dev> <363535.patch.34c32eed05d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363535#discussion_r1876404977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstackdocstheme/default.nix b/pkgs/development/python-modules/openstackdocstheme/default.nix
> @@ -14,9 +15,6 @@ buildPythonPackage rec {
>    version = "3.4.0";
>    pyproject = true;
>  
> -  # breaks on import due to distutils import through pbr.packaging
> -  disabled = pythonAtLeast "3.12";

openstack is very picky about versions and generally there is usually something that breaks in pbr or maybe in other parts up to openstackclient-full and I am pretty confident that 3.13 will most likely break some dependency again.
