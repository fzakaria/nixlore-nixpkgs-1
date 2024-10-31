From: "qxrein" <qxrein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd.nix: minor fixes
Date: Thu, 31 Oct 2024 12:58:20 +0000
Message-ID: <350937.rc1824412313@nixpkgs.nixlore.dev>
In-Reply-To: <350937.rc1824376784@nixpkgs.nixlore.dev>
References: <350937@nixpkgs.nixlore.dev> <350937.rc1824376784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350937#discussion_r1824412313
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/etcd/etcd.nix b/nixos/tests/etcd/etcd.nix
> @@ -1,25 +1,34 @@
> [...]
>    nodes = {
>      node = { ... }: {
> -      services.etcd.enable = true;
> +      services.etcd = {
> +        enable = true;
> +        # Ensure etcd is ready to accept connections
> +        extraConf = {
> +          "initial-advertise-peer-urls" = "http://localhost:2380";

ok
