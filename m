From: "ElleNajt" <ElleNajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.ibis-framework: 7.1.0 -> 8.0.0
Date: Sat, 24 Feb 2024 15:47:19 +0000
Message-ID: <288207.rc1501597244@nixpkgs.nixlore.dev>
In-Reply-To: <288207.patch.14980426d44d@nixpkgs.nixlore.dev>
References: <288207@nixpkgs.nixlore.dev> <288207.patch.14980426d44d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288207#discussion_r1501597244
X-GitHub-Login: ElleNajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -126,43 +127,35 @@ buildPythonPackage rec {
> [...]
> -    "--deselect=ibis/backends/tests/test_aggregation.py::test_aggregate_grouped"
> +    "test_vectorized_udf"
> +    "test_s3_403_fallback"
> +    "test_map_merge_udf"
> +    "test_udf"
> +    "test_map_udf"
> +    # DataFusion error
> +    "datafusion"

I think we don't need to disable datafusion tests if we update the version: https://github.com/NixOS/nixpkgs/pull/289323
