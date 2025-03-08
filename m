From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpn-slice: fix script startup with python > 3.11 on darwin, modernize a little
Date: Sat, 08 Mar 2025 21:51:18 +0000
Message-ID: <385356.rc1986161757@nixpkgs.nixlore.dev>
In-Reply-To: <385356.rc1974321639@nixpkgs.nixlore.dev>
References: <385356@nixpkgs.nixlore.dev> <385356.rc1974321639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385356#discussion_r1986161757
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpn-slice/default.nix b/pkgs/tools/networking/vpn-slice/default.nix
> @@ -35,6 +35,7 @@ buildPythonApplication rec {
>    propagatedBuildInputs = with python3Packages; [
>      setproctitle
>      dnspython
> +    setuptools

You also need to change propagatedBuildInputs to dependencies. see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters

I just pushed the change myself.
