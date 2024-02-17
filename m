From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/etcd: enable aarch64-linux
Date: Sat, 17 Feb 2024 13:03:53 +0000
Message-ID: <288801.rc1493333508@nixpkgs.nixlore.dev>
In-Reply-To: <288801.patch.7809138b7fe6@nixpkgs.nixlore.dev>
References: <288801@nixpkgs.nixlore.dev> <288801.patch.7809138b7fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288801#discussion_r1493333508
X-GitHub-Login: endocrimes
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

Do we still need `handleTestOn` any more or can this "just" become a `handleTest`?
