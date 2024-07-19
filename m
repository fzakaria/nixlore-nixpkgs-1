From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add options for graceful node shutdown and kubelet config
Date: Fri, 19 Jul 2024 16:29:45 +0000
Message-ID: <328385.rc1684614111@nixpkgs.nixlore.dev>
In-Reply-To: <328385.patch.c58c1e8f55f4@nixpkgs.nixlore.dev>
References: <328385@nixpkgs.nixlore.dev> <328385.patch.c58c1e8f55f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328385#discussion_r1684614111
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -359,6 +359,53 @@ in
> [...]
> +        graceful node shutdowns where the kubelet attempts to detect
> +        node system shutdown and terminates pods running on the node. See the
> +        [documentation](https://kubernetes.io/docs/concepts/cluster-administration/node-shutdown/#graceful-node-shutdown)
> +        for further information.
> +      '';
> +
> +      shutdownGracePeriod = lib.mkOption {
> +        type = lib.types.nonEmptyStr;

I think, we should use `int` here. (Not that I care that much. But a person very much into typing made me re-do after merged [!!] (reverted!) another module because of this.)
It's important to mention the unit will be seconds then.
