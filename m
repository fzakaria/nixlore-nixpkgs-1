From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.orbax-checkpoint: init at 0.5.3
Date: Thu, 16 Nov 2023 15:11:22 +0000
Message-ID: <266467.rc1395872888@nixpkgs.nixlore.dev>
In-Reply-To: <266467.patch.1a06b7f1290c@nixpkgs.nixlore.dev>
References: <266467@nixpkgs.nixlore.dev> <266467.patch.1a06b7f1290c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266467#discussion_r1395872888
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  doCheck = false;
> +
> +  passthru.tests = {
> +    check = self.overridePythonAttrs (_: { doCheck = true; });
> +  };

Does it cause a circular import or something?
It would be good to have a short comment.
