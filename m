From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.listparser: init at 0.20
Date: Tue, 25 Jun 2024 12:30:15 +0000
Message-ID: <322192.rc1652726737@nixpkgs.nixlore.dev>
In-Reply-To: <322192.rc1651487633@nixpkgs.nixlore.dev>
References: <322192@nixpkgs.nixlore.dev> <322192.rc1651487633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322192#discussion_r1652726737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/listparser/default.nix b/pkgs/development/python-modules/listparser/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    poetry-core
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  propagatedBuildInputs = [

> switched to `stdenv.mkDerivation`, where only the standard attributes are available.

That is wrong. python packages under python-modules have to use buildPythonPackage unless they are build outputs of other packages or have special exceptions which is not the case here. That you don't like the naming doesn't free you of that.
