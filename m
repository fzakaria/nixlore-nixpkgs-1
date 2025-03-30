From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyotb: init at 2.1.0
Date: Sun, 30 Mar 2025 14:43:33 +0000
Message-ID: <394552.rc2020175508@nixpkgs.nixlore.dev>
In-Reply-To: <394552.patch.899c6a51e2db@nixpkgs.nixlore.dev>
References: <394552@nixpkgs.nixlore.dev> <394552.patch.899c6a51e2db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394552#discussion_r2020175508
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyotb/default.nix b/pkgs/development/python-modules/pyotb/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  pytest-cov-stub,
> +  requests,
> +  writableTmpDirAsHomeHook,
> +}:
> +let
> +  # fetch the test data separately or else none of the test will work
> +  # https://github.com/orfeotoolbox/pyotb/blob/develop/tests/tests_data.py
> +  spotImage = pkgs.fetchurl {

```suggestion
  spotImage = fetchurl {
```
And directly add `fetchurl` to the inputs.
