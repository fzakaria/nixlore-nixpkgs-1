From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-dt: init at 0.4.1
Date: Thu, 25 Jul 2024 22:11:04 +0000
Message-ID: <328979.rc1692200828@nixpkgs.nixlore.dev>
In-Reply-To: <328979.patch.78eb75ea5517@nixpkgs.nixlore.dev>
References: <328979@nixpkgs.nixlore.dev> <328979.patch.78eb75ea5517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328979#discussion_r1692200828
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-dt.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-dt.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-w"
> +    "-X 'main.BuildDate=1970-01-01 00:00:00 UTC'"
> +    "-X 'main.Commit=v${version}'"
> +  ];
> +
> +  # NOTE: Remove the install and upgrade hooks.
> +  postPatch = ''
> +    sed -i '/^hooks:/,+2 d' plugin.yaml

you may want to try using `substituteInPlace` if possible
```nix
# dont forget to import it too!
substituteInPlace plugin.yaml \
  --replace-fail "what you want to replace" "new content"
```
