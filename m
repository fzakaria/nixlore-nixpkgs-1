From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm-mapkubeapis: init at 0.4.1
Date: Sat, 13 Apr 2024 08:27:23 +0000
Message-ID: <301933.rc1563865539@nixpkgs.nixlore.dev>
In-Reply-To: <301933.patch.b26ccee60e3c@nixpkgs.nixlore.dev>
References: <301933@nixpkgs.nixlore.dev> <301933.patch.b26ccee60e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301933#discussion_r1563865539
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-mapkubeapis.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-mapkubeapis.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sed -i '/^hooks:/,+2 d' plugin.yaml
> +  '';
> +
> +  postInstall = ''
> +    install -dm755 $out/${pname}
> +    mv $out/bin $out/${pname}/
> +    install -m644 -Dt $out/${pname}/config/ config/Map.yaml
> +    install -m644 -Dt $out/${pname} plugin.yaml

```suggestion
    install -dm755 $out/helm-mapkubeapis
    mv $out/bin $out/helm-mapkubeapis/
    install -m644 -Dt $out/helm-mapkubeapis/config/ config/Map.yaml
    install -m644 -Dt $out/helm-mapkubeapis plugin.yaml
```

Interpolating `pname` is discouraged.
