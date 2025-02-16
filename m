From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: fix build on aarch64-linux
Date: Sun, 16 Feb 2025 14:06:32 +0000
Message-ID: <382161.rc1957334983@nixpkgs.nixlore.dev>
In-Reply-To: <382161.rc1957129065@nixpkgs.nixlore.dev>
References: <382161@nixpkgs.nixlore.dev> <382161.rc1957129065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382161#discussion_r1957334983
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -79,8 +79,8 @@ python3Packages.buildPythonApplication rec {
>        "test_connect_extensions"
>        "test_connect_prql"
>      ]
> -    ++ lib.optionals (stdenv.hostPlatform.system == "aarch64-darwin") [
> -      # Test incorrectly tries to load a dylib compiled for x86_64
> +    ++ lib.optionals stdenv.hostPlatform.isAarch64 [

Oops, I reverted it with a forced push from an outdated branch because I wanted to restart the failing GHA check.
