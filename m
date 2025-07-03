From: "nolith" <nolith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: 1.2.2 -> 1.3.1
Date: Thu, 03 Jul 2025 12:08:18 +0000
Message-ID: <422065.rc2182622004@nixpkgs.nixlore.dev>
In-Reply-To: <422065.patch.4433aa4f3fdb@nixpkgs.nixlore.dev>
References: <422065@nixpkgs.nixlore.dev> <422065.patch.4433aa4f3fdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422065#discussion_r2182622004
X-GitHub-Login: nolith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
> @@ -109,8 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
>            "test/sql/copy/csv/test_sniff_httpfs.test"
>            "test/sql/httpfs/internal_issue_2490.test"
>            # fails with incorrect result
> -          # Upstream issue https://github.com/duckdb/duckdb/issues/14294
> -          "test/sql/copy/file_size_bytes.test"
> +          "test/issues/general/test_17757.test"

This test was added as regression checker for https://github.com/duckdb/duckdb/issues/17757

It failed for me on aarch64-linux. I'll test it on other platforms and report back
