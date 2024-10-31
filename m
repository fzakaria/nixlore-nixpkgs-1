From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd.nix: minor fixes
Date: Thu, 31 Oct 2024 12:38:17 +0000
Message-ID: <350937.rc1824376784@nixpkgs.nixlore.dev>
In-Reply-To: <350937.patch.3270e162e6b6@nixpkgs.nixlore.dev>
References: <350937@nixpkgs.nixlore.dev> <350937.patch.3270e162e6b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350937#discussion_r1824376784
X-GitHub-Login: superherointj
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

This should be a default value for the service configuration. We should assume it works locally minimally.

The test is to the test the NixOS module. If you are having to add extra configuration like this, this is the wrong fix, the fix should be done to the etcd NixOS module [or something else].

Also, the etcd module has options for these values:
- https://search.nixos.org/options?query=services.etcd
- https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/etcd.nix

The explicit (network) configuration should not be necessary.
