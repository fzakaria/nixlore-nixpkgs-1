From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocrodjvu: init at 0.13.2
Date: Thu, 12 Dec 2024 09:08:27 +0000
Message-ID: <277773.rc1881667407@nixpkgs.nixlore.dev>
In-Reply-To: <277773.rc1881666576@nixpkgs.nixlore.dev>
References: <277773@nixpkgs.nixlore.dev> <277773.rc1881666576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277773#discussion_r1881667407
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocrodjvu/package.nix b/pkgs/by-name/oc/ocrodjvu/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    ++ lib.optional withOcrad ocrad;
> +
> +  dependencies = with python3Packages; [
> +    lxml
> +    python-djvulibre
> +  ];
> +
> +  nativeCheckInputs = [ python3Packages.unittestCheckHook ];

Oh and you probably want cuneiform, gocr and ocrad in propagatedBuildInputs instead.
