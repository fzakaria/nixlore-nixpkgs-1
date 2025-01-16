From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Thu, 16 Jan 2025 16:26:55 +0000
Message-ID: <355506.rc1918851101@nixpkgs.nixlore.dev>
In-Reply-To: <355506.rc1916438261@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.rc1916438261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1918851101
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/klayout/default.nix b/pkgs/development/python-modules/klayout/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildInputs = [
> +    curl
> +    expat
> +    libpng
> +  ];
> +
> +  pythonImportsCheck = [ "klayout" ];
> +

`klayout` is a full C++ application with python and ruby interfaces. There is a set of tests for the full application. However, this library is a subset of the full package only containing the python interface, and I believe that it comes with no separate tests.
