From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pennylane: init at 0.43.2
Date: Mon, 29 Dec 2025 22:24:11 +0000
Message-ID: <415364.rc2651872624@nixpkgs.nixlore.dev>
In-Reply-To: <415364.patch.9a6664318337@nixpkgs.nixlore.dev>
References: <415364@nixpkgs.nixlore.dev> <415364.patch.9a6664318337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415364#discussion_r2651872624
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autoray/default.nix b/pkgs/development/python-modules/autoray/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "autoray";
> +  version = "0.8.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchPypi {

Let's use `fetchFromGitHub` instead. This is strongly preferred to using PyPi.
