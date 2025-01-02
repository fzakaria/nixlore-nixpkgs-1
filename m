From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: kubelet.extraConfig should be `attrsOf json.type`
Date: Thu, 02 Jan 2025 18:37:40 +0000
Message-ID: <366592.rc1901157697@nixpkgs.nixlore.dev>
In-Reply-To: <366592.patch.66ddf84c3362@nixpkgs.nixlore.dev>
References: <366592@nixpkgs.nixlore.dev> <366592.patch.66ddf84c3362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366592#discussion_r1901157697
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/kubelet.nix b/nixos/modules/services/cluster/kubernetes/kubelet.nix
> @@ -205,9 +205,14 @@ in
> [...]
> +        Kubernetes kubelet extra configuration file entries.
> +
> +        See also [Set Kubelet Parameters Via A Configuration File](https://kubernetes.io/docs/tasks/administer-cluster/kubelet-config-file/)
> +        and [Kubelet Configuration](https://kubernetes.io/docs/reference/config-api/kubelet-config.v1beta1/).
> +      '';
>        default = { };
> -      type = attrsOf attrs;
> +      type = attrsOf anything;

This should probably use, say, `inherit (pkgs.formats.json { }) type;` instead. (Well, actually `attrsOf ((pkgs.formats.json { }).type)` since it’s getting merged, I suppose. Though also I suspect the current non‐recursive merge is pretty confusing, since e.g. setting one setting under `authentication.*` will override all the others, but that’s out of scope for a simple type fix.)
