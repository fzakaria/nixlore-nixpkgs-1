From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-dt: init at 0.4.1
Date: Thu, 25 Jul 2024 22:12:15 +0000
Message-ID: <328979.rc1692202068@nixpkgs.nixlore.dev>
In-Reply-To: <328979.patch.78eb75ea5517@nixpkgs.nixlore.dev>
References: <328979@nixpkgs.nixlore.dev> <328979.patch.78eb75ea5517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328979#discussion_r1692202068
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-dt.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-dt.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  # NOTE: Remove the install and upgrade hooks.
> +  postPatch = ''
> +    sed -i '/^hooks:/,+2 d' plugin.yaml
> +  '';
> +
> +  doCheck = false;

Can you precise the cause of `doCheck = false` with a comment (no tests, broken, require network, ...)
