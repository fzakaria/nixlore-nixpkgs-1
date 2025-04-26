From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmotor: init at 0.6.0
Date: Sat, 26 Apr 2025 10:22:05 +0000
Message-ID: <398395.rc2061252424@nixpkgs.nixlore.dev>
In-Reply-To: <398395.patch.7283e23f7c25@nixpkgs.nixlore.dev>
References: <398395@nixpkgs.nixlore.dev> <398395.patch.7283e23f7c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398395#discussion_r2061252424
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt-distutils/default.nix b/pkgs/development/python-modules/pyqt-distutils/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +in
> +buildPythonPackage {
> +  inherit pname version;
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-7luMMNOwpHOlwj5DsqKc6OR/p7SNjckYFpU9o3vAU+g=";
> +  };
> +  meta = {

Can you add `pythonImportsCheck`? Also add `doCheck = false; # no tests` if not tests are present
