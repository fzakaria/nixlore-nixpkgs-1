From: "a1994sc" <a1994sc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-dt: init at 0.4.1
Date: Thu, 25 Jul 2024 22:53:35 +0000
Message-ID: <328979.rc1692241331@nixpkgs.nixlore.dev>
In-Reply-To: <328979.rc1692202893@nixpkgs.nixlore.dev>
References: <328979@nixpkgs.nixlore.dev> <328979.rc1692202893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328979#discussion_r1692241331
X-GitHub-Login: a1994sc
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

So `helm` requires that "plug-ins" have a folder structure with the plug-in name, `helm-dt`, a file named `plugins.yaml` inside. Per official [docs](https://helm.sh/docs/topics/plugins/#building-plugins)

The plug-ins themselves really require the use of the `wrapHelm` function, which like the below example:

```nix
{
  environment.systemPackages = with pkgs; [
    (wrapHelm kubernetes-helm {
      plugins = with pkgs.kubernetes-helmPlugins; [
        helm-secrets
        helm-diff
        helm-s3
        helm-git
      ];
    }) 
  ];
}
```

Creates a package with the following contents:

```bash
$ ls /nix/store/*-helm-3.15.3
bin  helm-diff  share

$ ls /nix/store/*-helm-3.15.3/helm-diff
bin  plugin.yaml
```

So it is not really possible for me to simply refactor it to be more inline with the nix style

Existing:
- [`helm-unittest`](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix#L22-L25)
- [`helm-s3`](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix#L31-L33)
