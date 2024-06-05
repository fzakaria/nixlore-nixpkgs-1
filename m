From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: documentation updates
Date: Wed, 05 Jun 2024 11:48:16 +0000
Message-ID: <314395.rc1627601585@nixpkgs.nixlore.dev>
In-Reply-To: <314395.patch.fb6d337506f9@nixpkgs.nixlore.dev>
References: <314395@nixpkgs.nixlore.dev> <314395.patch.fb6d337506f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314395#discussion_r1627601585
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/docs/USAGE.md b/pkgs/applications/networking/cluster/k3s/docs/USAGE.md
> @@ -0,0 +1,58 @@
> [...]
> +    # 8472 # k3s, flannel: required if using multi-node for inter-node networking
> +  ];
> +  services.k3s.enable = true;
> +  services.k3s.role = "server";
> +  services.k3s.extraFlags = toString [
> +    # "--kubelet-arg=v=4" # Optionally add additional args to k3s
> +  ];
> +  environment.systemPackages = [ pkgs.k3s ];

This is done by the nixos module already: https://github.com/NixOS/nixpkgs/blob/22b57baf0987b044750398babf0230a0736c5eec/nixos/modules/services/cluster/k3s/default.nix#L155

```suggestion
```
