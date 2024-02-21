From: "jonpulsifer" <jonpulsifer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelet: set kubelet parameters via an intermediate configuration file
Date: Wed, 21 Feb 2024 00:36:33 +0000
Message-ID: <290119.rc1496719754@nixpkgs.nixlore.dev>
In-Reply-To: <290119.patch.26036ecf319c@nixpkgs.nixlore.dev>
References: <290119@nixpkgs.nixlore.dev> <290119.patch.26036ecf319c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290119#discussion_r1496719754
X-GitHub-Login: jonpulsifer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -33,6 +33,41 @@ let
>  
>    kubeconfig = top.lib.mkKubeConfig "kubelet" cfg.kubeconfig;
>  
> +  # Flag based settings are deprecated, use the `--config` flag with a
> +  # `KubeletConfiguration` struct.
> +  # https://kubernetes.io/docs/tasks/administer-cluster/kubelet-config-file/
> +  #
> +  # NOTE: registerWithTains requires a []core/v1.Taint, therefore requires

```suggestion
  # NOTE: registerWithTaints requires a []core/v1.Taint, therefore requires
```
