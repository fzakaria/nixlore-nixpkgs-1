From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Thu, 08 Aug 2024 09:01:21 +0000
Message-ID: <332183.rc1709004793@nixpkgs.nixlore.dev>
In-Reply-To: <332183.patch.81c0783c0e71@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev> <332183.patch.81c0783c0e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#discussion_r1709004793
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -340,6 +344,29 @@ in
> [...]
> +        [plugins."io.containerd.grpc.v1.cri".containerd.runtimes."custom"]
> +          runtime_type = "io.containerd.runc.v2"
> +        [plugins."io.containerd.grpc.v1.cri".containerd.runtimes."custom".options]
> +          BinaryName = "/usr/bin/custom-container-runtime"
> +      '';
> +      description = ''
> +        Config template for containerd, to be placed at
> +        /var/lib/rancher/k3s/agent/etc/containerd/config.toml.tmpl.

```suggestion
        `/var/lib/rancher/k3s/agent/etc/containerd/config.toml.tmpl`.
```
