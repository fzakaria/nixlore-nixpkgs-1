From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-kcp: init at 0.26.0
Date: Tue, 26 Nov 2024 18:03:46 +0000
Message-ID: <357444.rc1859023948@nixpkgs.nixlore.dev>
In-Reply-To: <357444.patch.2d04db6ed961@nixpkgs.nixlore.dev>
References: <357444@nixpkgs.nixlore.dev> <357444.patch.2d04db6ed961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357444#discussion_r1859023948
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubernetes-kcp/package.nix b/pkgs/by-name/ku/kubernetes-kcp/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  # TODO: The upstream has the additional version information pulled from go.mod
> +  # dependencies.
> +  ldflags = [
> +    "-X k8s.io/client-go/pkg/version.gitCommit=unknown"
> +    "-X k8s.io/client-go/pkg/version.gitTreeState=clean"
> +    "-X k8s.io/client-go/pkg/version.gitVersion=v${version}"
> +    # "-X k8s.io/client-go/pkg/version.gitMajor=${KUBE_MAJOR_VERSION}"
> +    # "-X k8s.io/client-go/pkg/version.gitMinor=${KUBE_MINOR_VERSION}"

You could use `lib.versions.major kubernetes.version` probably (same goes for minor)
