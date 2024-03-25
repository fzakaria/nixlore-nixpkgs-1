From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rockcraft: init at 1.2.2
Date: Mon, 25 Mar 2024 19:25:46 +0000
Message-ID: <295646.rc1538126035@nixpkgs.nixlore.dev>
In-Reply-To: <295646.patch.f06e35c31762@nixpkgs.nixlore.dev>
References: <295646@nixpkgs.nixlore.dev> <295646.patch.f06e35c31762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295646#discussion_r1538126035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spdx-lookup/default.nix b/pkgs/development/python-modules/spdx-lookup/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bbqsrc";
> +    repo = "spdx-lookup-python";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-jtzhqRAj1BWdU8AuR7Gr343mL5alLXhi+SyCkCI5AAU=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [

We cannot use python3 inside of pythonPackages. Please use the packages directly as inputs
