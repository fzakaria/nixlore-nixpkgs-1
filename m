From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.swh-core: enable `systemd` tests
Date: Thu, 27 Mar 2025 17:30:51 +0000
Message-ID: <393769.rc2017247088@nixpkgs.nixlore.dev>
In-Reply-To: <393769.patch.8ca292031374@nixpkgs.nixlore.dev>
References: <393769@nixpkgs.nixlore.dev> <393769.patch.8ca292031374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393769#discussion_r2017247088
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-core/default.nix b/pkgs/development/python-modules/swh-core/default.nix
> @@ -92,29 +98,20 @@ buildPythonPackage rec {
> [...]
> -      "test_uncompress_upper_archive_extension"
> -      # AssertionError: |500 - 632.1152460000121| not within 100
> -      "test_timed_coroutine"
> -      "test_timed_start_stop_calls"
> -      "test_timed"
> -      "test_timed_no_metric"
> -    ];
> +  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin) [

```suggestion
  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
```
nit X)
