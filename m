From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python3Packages.mtcnn: init at 0.1.1; python3Packages.retinaface: init at 0.0.17; python3Packages.deepface: init at 0.0.92; python3Packages.tf-keras: fix dependencies
Date: Wed, 31 Jul 2024 07:17:09 +0000
Message-ID: <331179.rc1698019963@nixpkgs.nixlore.dev>
In-Reply-To: <331179.patch.7a22485731a0@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev> <331179.patch.7a22485731a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179#discussion_r1698019963
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mtcnn/default.nix b/pkgs/development/python-modules/mtcnn/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      --replace-fail "tests_require=['nose']," ""
> +
> +    # https://github.com/tensorflow/tensorflow/issues/15736
> +    substituteInPlace mtcnn/network/factory.py \
> +      --replace-fail "tensorflow." ""
> +  '';
> +
> +  nativeCheckInputs = [ nose3 ];

We are actively trying to remove nose, and `nose3` is known to not be a good replacement 
- https://github.com/NixOS/nixpkgs/issues/326513#issuecomment-2254632584
