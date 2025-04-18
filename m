From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb_11: fix clang template erros
Date: Fri, 18 Apr 2025 01:42:59 +0000
Message-ID: <399141.rc2049859315@nixpkgs.nixlore.dev>
In-Reply-To: <399141.patch.8fc08301ce00@nixpkgs.nixlore.dev>
References: <399141@nixpkgs.nixlore.dev> <399141.patch.8fc08301ce00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399141#discussion_r2049859315
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvdb/11.nix b/pkgs/development/libraries/openvdb/11.nix
> @@ -10,9 +12,26 @@ openvdb.overrideAttrs (old: rec {
> [...]
>    };
> +
> +  patches = lib.optionals stdenv.cc.isClang [
> +    # Fix Clang/LLVM build issues, originally resolved in version 12.0.1:
> +    # https://github.com/AcademySoftwareFoundation/openvdb/pull/1977
> +    (fetchpatch {
> +      name = "fix-clang-template-errors.patch";
> +      url = "https://github.com/AcademySoftwareFoundation/openvdb/commit/e3ee8508ac3b3ff932859652f88f4e524c656be2.patch";

Commit should be https://github.com/AcademySoftwareFoundation/openvdb/commit/930c3acb8e0c7c2f1373f3a70dc197f5d04dfe74, we should be using the merged commit and not the PR's commit.
