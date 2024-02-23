From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelet: set kubelet parameters via an intermediate configuration file
Date: Fri, 23 Feb 2024 07:54:01 +0000
Message-ID: <290119.rc1500308743@nixpkgs.nixlore.dev>
In-Reply-To: <290119.rc1499904567@nixpkgs.nixlore.dev>
References: <290119@nixpkgs.nixlore.dev> <290119.rc1499904567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290119#discussion_r1500308743
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -33,6 +33,41 @@ let
> [...]
> +  #
> +  kubeletConfig = pkgs.writeText "kubelet-config" (builtins.toJSON ({
> +    apiVersion = "kubelet.config.k8s.io/v1beta1";
> +    kind = "KubeletConfiguration";
> +    address = cfg.address;
> +    port = cfg.port;
> +    authentication = {
> +      x509 = { } // (lib.optionalAttrs (cfg.clientCaFile != null) { clientCAFile = cfg.clientCaFile; });

I see, will fix :+1:
