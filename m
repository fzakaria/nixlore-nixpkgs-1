From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.{gdsfactory,kfactory,klayout,rectangle-packer,rectpack,ruamel-yaml-string}: init
Date: Mon, 10 Feb 2025 10:32:18 +0000
Message-ID: <355506.rc1948803587@nixpkgs.nixlore.dev>
In-Reply-To: <355506.rc1947554742@nixpkgs.nixlore.dev>
References: <355506@nixpkgs.nixlore.dev> <355506.rc1947554742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355506#discussion_r1948803587
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rectangle-packer/default.nix b/pkgs/development/python-modules/rectangle-packer/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail 'Cython<3.0.0' 'Cython'
> +  '';
> +
> +  pythonImportsCheck = [ "rpack" ];
> +

Hi, thanks for pointing out how to make these tests work. I've incorporated your suggestion and squashed it with the initial package commit.
