From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: disable tests that fail on x86_64 && aarch64
Date: Wed, 09 Oct 2024 12:00:05 +0000
Message-ID: <347071.rc1793392431@nixpkgs.nixlore.dev>
In-Reply-To: <347071.rc1793289555@nixpkgs.nixlore.dev>
References: <347071@nixpkgs.nixlore.dev> <347071.rc1793289555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347071#discussion_r1793392431
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
> @@ -97,10 +97,13 @@ stdenv.mkDerivation (finalAttrs: {
>          "test/sql/attach/attach_remote.test"
>          "test/sql/copy/csv/test_sniff_httpfs.test"
>          "test/sql/httpfs/internal_issue_2490.test"
> +        # fails with incorrect result
> +        "test/sql/copy/file_size_bytes.test"

The hydra log from the initial issue shows the `x86_64-linux` failure: https://hydra.nixos.org/build/274192646/nixlog/1
