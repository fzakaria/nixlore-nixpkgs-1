From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubelet: set kubelet parameters via an intermediate configuration file
Date: Fri, 23 Feb 2024 07:55:17 +0000
Message-ID: <290119.rc1500309756@nixpkgs.nixlore.dev>
In-Reply-To: <290119.rc1499904964@nixpkgs.nixlore.dev>
References: <290119@nixpkgs.nixlore.dev> <290119.rc1499904964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290119#discussion_r1500309756
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -33,6 +33,41 @@ let
> [...]
> +    healthzPort = cfg.healthz.port;
> +    healthzBindAddress = cfg.healthz.bind;
> +  } // (lib.optionalAttrs (cfg.tlsCertFile != null)  { tlsCertFile = cfg.tlsCertFile; })
> +    // (lib.optionalAttrs (cfg.tlsKeyFile != null)   { tlsPrivateKeyFile = cfg.tlsKeyFile; })
> +    // (lib.optionalAttrs (cfg.clusterDomain != "")  { clusterDomain = cfg.clusterDomain; })
> +    // (lib.optionalAttrs (cfg.clusterDns != "")     { clusterDNS = [ cfg.clusterDns ] ; })
> +    // (lib.optionalAttrs (cfg.featureGates != [])   { featureGates = cfg.featureGates; })
> +  ));

Also fixing, ty :)
