From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: add containerdConfigTemplate option
Date: Sun, 11 Aug 2024 10:24:28 +0000
Message-ID: <332183.rc1712956249@nixpkgs.nixlore.dev>
In-Reply-To: <332183.patch.81c0783c0e71@nixpkgs.nixlore.dev>
References: <332183@nixpkgs.nixlore.dev> <332183.patch.81c0783c0e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332183#discussion_r1712956249
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/containerd-config.nix b/nixos/tests/k3s/containerd-config.nix
> @@ -0,0 +1,58 @@
> [...]
> +            "--disable coredns"
> +            "--disable local-storage"
> +            "--disable metrics-server"
> +            "--disable servicelb"
> +            "--disable traefik"
> +            "--node-name ${nodeName}"
> +          ];
> +          gracefulNodeShutdown = {

The `gracefulNodeShutdown` config shouldn't be relevant for this test. It also doesn't hurt, but kind of bloats the test IMO.
