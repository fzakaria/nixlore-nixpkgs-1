From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.2.3-unstable-2024-02-12_?= =?utf-8?q?=E2=86=92_2.2.4-unstable-2024-03-21?=
Date: Fri, 22 Mar 2024 15:34:06 +0000
Message-ID: <297808.rc1535782631@nixpkgs.nixlore.dev>
In-Reply-To: <297808.rc1535448589@nixpkgs.nixlore.dev>
References: <297808@nixpkgs.nixlore.dev> <297808.rc1535448589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297808#discussion_r1535782631
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -22,13 +22,13 @@ callPackage ./generic.nix args {
>    # IMPORTANT: Always use a tagged release candidate or commits from the
>    # zfs-<version>-staging branch, because this is tested by the OpenZFS
>    # maintainers.
> -  version = "2.2.3-unstable-2024-02-12";
> -  rev = "4635453d9f06771678b2125d5b45852b4d2eb04f";
> +  version = "2.2.4-unstable-2024-03-21";

Wait that is untrue… this is for the [`2.2.4-staging`](https://github.com/openzfs/zfs/tree/zfs-2.2.4-staging) branch, not `2.2.3-x` or some one-off revision. There’s a precedence of the zfsUnstable always trying to match the staging number. As a user, I would be confused by this looking for something matching the staging knowing how 2.2.3 has its kernel compat capped at 6.7--that is 2.2.3 would not give me a hint I could unstably bump to a new kernel version like 2.2.4 would.
