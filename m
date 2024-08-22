From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.131.1
Date: Thu, 22 Aug 2024 17:01:56 +0000
Message-ID: <296424.rc1727509420@nixpkgs.nixlore.dev>
In-Reply-To: <296424.rc1726749489@nixpkgs.nixlore.dev>
References: <296424@nixpkgs.nixlore.dev> <296424.rc1726749489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296424#discussion_r1727509420
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    "--skip test_sniff::sniff_justmime_remote"
> +    "--skip test_sniff::sniff_url_notcsv"
> +    "--skip test_sniff::sniff_url_snappy"
> +    "--skip test_sniff::sniff_url_snappy_noinfer"
> +    "--skip test_validate::validate_adur_public_toilets_dataset_with_json_schema_url"
> +    # Skip features that aren't enabled.
> +    "--skip test_luau"
> +    # Skip tests that cause OfBorg to fail.

[Package author mentions the json tests have historically been flaky.](https://github.com/jqnatividad/qsv/commit/4e44b1878b952c455c1922a66795b8c86a1b1dba) I've updated the version that includes this commit and removed these skips. I'll try to dig into this a little more if it's still an issue.
