From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ultralytics_thop: init at 2.0.8
Date: Fri, 06 Dec 2024 12:45:21 +0000
Message-ID: <344322.rc1873278589@nixpkgs.nixlore.dev>
In-Reply-To: <344322.patch.15ac7325ab8a@nixpkgs.nixlore.dev>
References: <344322@nixpkgs.nixlore.dev> <344322.patch.15ac7325ab8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344322#discussion_r1873278589
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ultralytics_thop/default.nix b/pkgs/development/python-modules/ultralytics_thop/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "ultralytics_thop";
> +  version = "2.0.8";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {

You'd better fetch from their GitHub repo, to avoid future risk of problems similar to https://github.com/ultralytics/ultralytics/issues/18027 / https://github.com/advisories/GHSA-7x29-qqmq-v6qc
