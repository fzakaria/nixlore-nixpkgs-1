From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: disable tests that fail on x86_64 && aarch64
Date: Wed, 09 Oct 2024 13:46:36 +0000
Message-ID: <347071.rc1793561676@nixpkgs.nixlore.dev>
In-Reply-To: <347071.patch.0b60c7a36208@nixpkgs.nixlore.dev>
References: <347071@nixpkgs.nixlore.dev> <347071.patch.0b60c7a36208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347071#discussion_r1793561676
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
> @@ -97,10 +97,13 @@ stdenv.mkDerivation (finalAttrs: {
>          "test/sql/attach/attach_remote.test"
>          "test/sql/copy/csv/test_sniff_httpfs.test"
>          "test/sql/httpfs/internal_issue_2490.test"
> +        # fails with incorrect result

```suggestion
        # fails with incorrect result
        # Upstream issue https://github.com/duckdb/duckdb/issues/14294
```

I've opened issue upstream. I think we should add the link for future reference.

Don't forget to squash commits after applying suggestion. Once we have a link (and feel free to use different working if you wish) It will be ready for merge from my side.
