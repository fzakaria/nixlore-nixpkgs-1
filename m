From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Tue, 05 Nov 2024 23:19:50 +0000
Message-ID: <345554.rc1830200849@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1830200849
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +        --replace-fail jefferson "# jefferson" \
> +        --replace-fail ubi-reader "# ubi-reader"

```suggestion
    substituteInPlace pyproject.toml \
      --replace-fail jefferson "# jefferson" \
      --replace-fail ubi-reader "# ubi-reader"
```
we use 2 spaces even for shell code in nix files
