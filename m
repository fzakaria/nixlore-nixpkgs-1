From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.textual: skip flaky tests also on linux
Date: Fri, 14 Feb 2025 11:11:14 +0000
Message-ID: <382008.rc1955974905@nixpkgs.nixlore.dev>
In-Reply-To: <382008.rc1955970388@nixpkgs.nixlore.dev>
References: <382008@nixpkgs.nixlore.dev> <382008.rc1955970388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382008#discussion_r1955974905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -59,15 +64,14 @@ buildPythonPackage rec {
> [...]
> -      "tests/test_focus.py"
> -    ];
> +  disabledTestPaths = [
> +    # Snapshot tests require syrupy<4
> +    "tests/snapshot_tests/test_snapshots.py"
> +
> +    # Flaky
> +    # RuntimeError: There is no current event loop in thread 'MainThread'.

Thanks for the reminder!
