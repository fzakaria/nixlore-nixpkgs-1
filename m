From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] python313Packages.atopile: 0.2.69 -> 0.11.2
Date: Mon, 11 Aug 2025 08:37:02 +0000
Message-ID: <393261.rc2266025850@nixpkgs.nixlore.dev>
In-Reply-To: <393261.patch.93364bdfa067@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev> <393261.patch.93364bdfa067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261#discussion_r2266025850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/atopile/default.nix b/pkgs/development/python-modules/atopile/default.nix
> @@ -64,59 +80,146 @@ buildPythonPackage rec {
> [...]
> +
> +      # Remove some of the slower test files
> +      rm ${lib.strings.concatStringsSep " " disabledTestsPaths}
> +    '';
> +
> +  disabledTests = [
> +    # timeout
> +    "test_build_error_logging"

```suggestion
    "test_build_error_logging"
    "test_performance_mifs_bus_params"
```
