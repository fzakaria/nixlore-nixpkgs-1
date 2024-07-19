From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add options for graceful node shutdown and kubelet config
Date: Fri, 19 Jul 2024 19:28:53 +0000
Message-ID: <328385.rc1684898586@nixpkgs.nixlore.dev>
In-Reply-To: <328385.rc1684614111@nixpkgs.nixlore.dev>
References: <328385@nixpkgs.nixlore.dev> <328385.rc1684614111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328385#discussion_r1684898586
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

Well. Let's leave as it is then. At least, I tried. ;-)
