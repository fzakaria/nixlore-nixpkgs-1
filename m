From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Make openai-triton/pytorch free again (and various fixes)
Date: Tue, 12 Dec 2023 11:19:52 +0000
Message-ID: <263048.rc1423850184@nixpkgs.nixlore.dev>
In-Reply-To: <263048.patch.6c8a5deaea4d@nixpkgs.nixlore.dev>
References: <263048@nixpkgs.nixlore.dev> <263048.patch.6c8a5deaea4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263048#discussion_r1423850184
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cleanlab/default.nix b/pkgs/development/python-modules/cleanlab/default.nix
> @@ -6,23 +6,27 @@
> [...]
> -in
> -buildPythonPackage {
> -  inherit pname version;
> -  format = "setuptools";
> -
> -  disabled = pythonOlder "3.8";
> +  pyproject = true;
> +  disabled = pythonOlder "3.7";

Just out of curiosity, why is this needed? When we don't `recurseIntoAttrs python37.pkgs` since a long time now.
