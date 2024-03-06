From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: extend k3s module
Date: Wed, 06 Mar 2024 08:38:06 +0000
Message-ID: <275180.rc1514034470@nixpkgs.nixlore.dev>
In-Reply-To: <275180.patch.a64423c7453d@nixpkgs.nixlore.dev>
References: <275180@nixpkgs.nixlore.dev> <275180.patch.a64423c7453d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275180#discussion_r1514034470
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -114,6 +207,128 @@ in
> [...]
> +      '';
> +      description = lib.mdDoc ''
> +        Packaged Helm charts that are linked to {file}`${chartDir}` before k3s starts.
> +        The attribute name will be used as the link target (relative to {file}`${chartDir}`).
> +        The specified charts will only be placed on the file system, you may use the
> +        [k3s Helm controller](https://docs.k3s.io/helm#using-the-helm-controller)
> +        to deploy the charts. This option only makes sense on server nodes
> +        (`role = server`).

suggestion: Can't we just forbid it on non-server nodes? I think automation beats documentation.
