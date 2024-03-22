From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.2.3-unstable-2024-02-12_?= =?utf-8?q?=E2=86=92_2.2.4-unstable-2024-03-21?=
Date: Fri, 22 Mar 2024 15:41:01 +0000
Message-ID: <297808.rc1535792333@nixpkgs.nixlore.dev>
In-Reply-To: <297808.rc1535448589@nixpkgs.nixlore.dev>
References: <297808@nixpkgs.nixlore.dev> <297808.rc1535448589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297808#discussion_r1535792333
X-GitHub-Login: amarshall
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

Disagree, because zfs_unstable can still end up being `version = "2.2.4"` (once release happens and there is no meaningful staging commits yet) and then `lib.versionOlder "2.2.4-unstable-2024-01-01" "2.2.4"` is false, even though it’s actually semantically true (whereas `lib.versionOlder "2.2.3-unstable-2024-01-01" "2.2.4"` is true).

I agree nixpkgs could use better handling of pre-release versions.
