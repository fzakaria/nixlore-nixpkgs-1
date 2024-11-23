From: "rytswd" <rytswd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-kcp: init at 0.26.0
Date: Sat, 23 Nov 2024 20:41:33 +0000
Message-ID: <357444.rc1855265935@nixpkgs.nixlore.dev>
In-Reply-To: <357444.rc1855174917@nixpkgs.nixlore.dev>
References: <357444@nixpkgs.nixlore.dev> <357444.rc1855174917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357444#discussion_r1855265935
X-GitHub-Login: rytswd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kcp/default.nix b/pkgs/applications/networking/cluster/kcp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  ldflags = [
> +    "-X k8s.io/client-go/pkg/version.gitCommit=${rev}"
> +    "-X k8s.io/client-go/pkg/version.gitTreeState=clean"
> +    "-X k8s.io/client-go/pkg/version.gitVersion=v${version}"
> +    # "-X k8s.io/client-go/pkg/version.gitMajor=${KUBE_MAJOR_VERSION}"
> +    # "-X k8s.io/client-go/pkg/version.gitMinor=${KUBE_MINOR_VERSION}"
> +    "-X k8s.io/client-go/pkg/version.buildDate=unknown"
> +    "-X k8s.io/component-base/version.gitCommit=${rev}"

@Aleksanaa Could you elaborate why that's the case? Is this just customary, and/or because it's easier to update the reference for updates by simply using the tag?
This will be a slight diversion from the original binary, and when it is as simple as providing a commit reference, I thought it's worth keeping it around. (Also we should technically have the Kubernetes major / minor version reference, which would ensure the Nix package will be the same as the official binary.)
