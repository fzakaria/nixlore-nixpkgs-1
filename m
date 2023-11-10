From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unimatrix: init at unstable-2023-04-25
Date: Fri, 10 Nov 2023 00:45:23 +0000
Message-ID: <264716.rc1388741490@nixpkgs.nixlore.dev>
In-Reply-To: <264716.patch.861c59269ad7@nixpkgs.nixlore.dev>
References: <264716@nixpkgs.nixlore.dev> <264716.patch.861c59269ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264716#discussion_r1388741490
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unimatrix/package.nix b/pkgs/by-name/un/unimatrix/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  version = "unstable-2023-04-25";
> +  format = "other";
> +
> +  src = fetchFromGitHub {
> +    owner = "will8211";
> +    repo = pname;
> +    rev = "65793c237553bf657af2f2248d2a2dc84169f5c4";
> +    hash = "sha256-MtHsoZvUpYPQ5O9CJC7TwcOQOT4ATfyNpoozWYSlI7Q=";

There was a [hash mismatch](https://github.com/NixOS/nixpkgs/pull/264716/checks?check_run_id=18545967268). I think it was caused because the `hash` attribute is the one from when `leaveDotGit = true;` was being used, which should cause a different hash.

The following suggestion sets the hash to the one returned by:

```bash
nix-prefetch-git https://github.com/will8211/unimatrix.git 65793c237553bf657af2f2248d2a2dc84169f5c4`
```

```suggestion
    hash = "sha256-fiaVEc0rtZarUQlUwe1V817qWRx4LnUyRD/j2vWX5NM=";
```
