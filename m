From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dwarfs:_0.7.5_=E2=86=92_0.9.10?=
Date: Sun, 23 Jun 2024 19:27:56 +0000
Message-ID: <321996.rc1650168092@nixpkgs.nixlore.dev>
In-Reply-To: <321996.patch.9bb686f06421@nixpkgs.nixlore.dev>
References: <321996@nixpkgs.nixlore.dev> <321996.patch.9bb686f06421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321996#discussion_r1650168092
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dwarfs/default.nix b/pkgs/tools/filesystems/dwarfs/default.nix
> @@ -90,17 +91,31 @@ stdenv.mkDerivation {
> [...]
>    # these fail inside of the sandbox due to missing access
>    # to the FUSE device
> -  GTEST_FILTER = "-dwarfs/tools_test.end_to_end/*:dwarfs/tools_test.mutating_ops/*";
> +  GTEST_FILTER =
> +    let
> +      disabledTests = [
> +        "dwarfs/tools_test.end_to_end/*"
> +        "dwarfs/tools_test.mutating_ops/*"

```suggestion
```

This test category doesn't seem to exist anymore, this line can be dropped.
