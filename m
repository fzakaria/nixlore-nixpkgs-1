From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.py-slvs: init at 1.0.6
Date: Sun, 02 Jun 2024 23:18:01 +0000
Message-ID: <316751.rc1623669687@nixpkgs.nixlore.dev>
In-Reply-To: <316751.patch.c73d78095895@nixpkgs.nixlore.dev>
References: <316751@nixpkgs.nixlore.dev> <316751.patch.c73d78095895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316751#discussion_r1623669687
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-slvs/default.nix b/pkgs/development/python-modules/py-slvs/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pyproject = true;
> +
> +  nativeBuildInputs = with pkgs; [
> +    swig
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [

I'd recommend changing over from `propagatedBuildInputs` to the new naming for build-time python dependencies: `build-system`.

If you're wondering: this naming is taken directly from `pyproject.toml`, which also uses `build-system`

```suggestion
  build-system = [
```
