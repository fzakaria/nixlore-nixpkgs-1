From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_clickhouse:_25.3.5.42_=E2=86=92_25.7.4.11?=
Date: Fri, 11 Jul 2025 13:38:07 +0000
Message-ID: <423835.rc2200775952@nixpkgs.nixlore.dev>
In-Reply-To: <423835.patch.02419e28958f@nixpkgs.nixlore.dev>
References: <423835@nixpkgs.nixlore.dev> <423835.patch.02419e28958f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423835#discussion_r2200775952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
> @@ -0,0 +1,185 @@
> [...]
> +    $NIX_BUILD_TOP/$sourceRoot/build/programs/clickhouse local --query 'SELECT 1' | grep 1
> +  '';
> +
> +  # Builds in 7+h with 2 cores, and ~20m with a big-parallel builder.
> +  requiredSystemFeatures = [ "big-parallel" ];
> +
> +  passthru = {
> +    tests.clickhouse = if (!lts) then nixosTests.clickhouse else nixosTests.clickhouse-lts;

```suggestion
    tests.clickhouse = if lts then nixosTests.clickhouse-lts else nixosTests.clickhouse;
```
Inverting conditions to not have a not usually makes them easier to read and reason about
