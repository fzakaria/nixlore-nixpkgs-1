From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-dt: init at 0.4.1
Date: Thu, 25 Jul 2024 22:19:08 +0000
Message-ID: <328979.rc1692208772@nixpkgs.nixlore.dev>
In-Reply-To: <328979.rc1692202893@nixpkgs.nixlore.dev>
References: <328979@nixpkgs.nixlore.dev> <328979.rc1692202893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328979#discussion_r1692208772
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-dt.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-dt.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  doCheck = false;
> +  CGO_ENABLED = 1;
> +
> +  postInstall = ''
> +    install -dm755 $out/helm-dt/bin
> +    mv $out/bin/dt $out/helm-dt/bin/dt
> +    rmdir $out/bin

nixpkgs convention are quite strict when it comes to derivation content, and binaries are expected to be located within `$out/bin`. Is it possible for you to patch this?
