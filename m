From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowsql: Add support for darwin platforms
Date: Fri, 28 Jun 2024 08:19:05 +0000
Message-ID: <320328.rc1658337915@nixpkgs.nixlore.dev>
In-Reply-To: <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
References: <320328@nixpkgs.nixlore.dev> <320328.patch.ab9278f2dfc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320328#discussion_r1658337915
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/snowsql/darwin.nix b/pkgs/applications/misc/snowsql/darwin.nix
> @@ -0,0 +1,56 @@
> [...]
> +    else "x86_64";
> +in
> +  stdenv.mkDerivation rec {
> +    inherit pname version meta;
> +    dontStrip = true;
> +
> +    src = fetchurl {
> +      url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor version}/darwin_${arch}/snowsql-${version}-darwin_${arch}.pkg";

```suggestion
      url = "https://sfc-repo.snowflakecomputing.com/snowsql/bootstrap/${lib.versions.majorMinor finalAttrs.version}/darwin_${arch}/snowsql-${finalAttrs.version}-darwin_${stdenvNoCC.hostPlatform.darwinArch}.pkg";
```
