From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r2r,pythonPackages311.{flupy,vecs}: init at 0.2.51
Date: Fri, 12 Jul 2024 14:54:46 +0000
Message-ID: <326237.rc1676061093@nixpkgs.nixlore.dev>
In-Reply-To: <326237.r2175082755@nixpkgs.nixlore.dev>
References: <326237@nixpkgs.nixlore.dev> <326237.r2175082755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326237#discussion_r1676061093
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2r/package.nix b/pkgs/by-name/r2/r2r/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'fastapi = "^0.109.2"' 'fastapi = "*"' \
> +      --replace-fail 'redis = "^5.0.4"' 'redis = "*"' \
> +      --replace-fail 'fsspec = "^2024.6.0"' 'fsspec = "*"' \
> +      --replace-fail 'uvicorn = "^0.27.0.post1"' 'uvicorn = "*"'
> +  '';
> +
> +  nativeBuildInputs = with python3.pkgs; [

```suggestion
  build-system = with python3.pkgs; [
```
We are migrating to `build-system/dependencies`.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
