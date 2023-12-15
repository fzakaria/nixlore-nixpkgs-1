From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Fri, 15 Dec 2023 00:25:53 +0000
Message-ID: <272997.rc1427431174@nixpkgs.nixlore.dev>
In-Reply-To: <272997.patch.64365bbfced4@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.patch.64365bbfced4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1427431174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnf-plugins-core/default.nix b/pkgs/development/python-modules/dnf-plugins-core/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +    ln $out/bin/dnf-utils $out/bin/reposync
> +    ln $out/bin/dnf-utils $out/bin/repotrack
> +    ln $out/bin/dnf-utils $out/bin/yum-builddep
> +    ln $out/bin/dnf-utils $out/bin/yum-config-manager
> +    ln $out/bin/dnf-utils $out/bin/yum-debug-dump
> +    ln $out/bin/dnf-utils $out/bin/yum-debug-restore
> +    ln $out/bin/dnf-utils $out/bin/yum-groups-manager
> +    ln $out/bin/dnf-utils $out/bin/yumdownloader

nit: we could use a construct like the following to make this less repetitive. 

```
for bin in debuginfo-install needs-restarting find-repos-of-install repo-graph; do
  ln $out/bin/dnf-utils $out/bin/$bin
done
```
since we can't just copy the commands anyway, I think this could be a good idea
