From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/etcd: enable aarch64-linux
Date: Fri, 22 Mar 2024 17:05:34 +0000
Message-ID: <288801.rc1535913183@nixpkgs.nixlore.dev>
In-Reply-To: <288801.rc1493334989@nixpkgs.nixlore.dev>
References: <288801@nixpkgs.nixlore.dev> <288801.rc1493334989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288801#discussion_r1535913183
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -288,8 +288,8 @@ in {
>    activation-etc-overlay-mutable = runTest ./activation/etc-overlay-mutable.nix;
>    activation-etc-overlay-immutable = runTest ./activation/etc-overlay-immutable.nix;
>    activation-perlless = runTest ./activation/perlless.nix;
> -  etcd = handleTestOn ["x86_64-linux"] ./etcd.nix {};
> -  etcd-cluster = handleTestOn ["x86_64-linux"] ./etcd-cluster.nix {};
> +  etcd = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./etcd/etcd.nix {};
> +  etcd-cluster = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./etcd/etcd-cluster.nix {};

OfBorg is green for `aarch64-linux`:

![image](https://github.com/NixOS/nixpkgs/assets/5861043/70e3a686-c4bd-4d4c-96dd-b60a4573c5e4)

![image](https://github.com/NixOS/nixpkgs/assets/5861043/0b35ca8e-8436-4101-a3de-df5f0c9d8a91)
