From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/k3s: add etcd backend
Date: Thu, 15 Feb 2024 06:12:48 +0000
Message-ID: <288790.rc1490461972@nixpkgs.nixlore.dev>
In-Reply-To: <288790.patch.1930ecaa743a@nixpkgs.nixlore.dev>
References: <288790@nixpkgs.nixlore.dev> <288790.patch.1930ecaa743a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288790#discussion_r1490461972
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/etcd.nix b/nixos/tests/k3s/etcd.nix
> @@ -0,0 +1,101 @@
> [...]
> +    with subtest("should wait for etcdctl endpoint status to succeed"):
> +        etcd.wait_until_succeeds("etcdctl endpoint status")
> +
> +    with subtest("should start k3s"):
> +        k3s.start()
> +        k3s.wait_for_unit("k3s")
> +
> +    with subtest("should test if kubectl works"):

K3S auth (kubeconfig) is configured before these actions?
