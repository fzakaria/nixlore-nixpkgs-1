From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Thu, 12 Dec 2024 13:18:29 +0000
Message-ID: <345554.rc1882046988@nixpkgs.nixlore.dev>
In-Reply-To: <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.patch.0d8676b6a426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1882046988
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    makeWrapper
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail jefferson "# jefferson" \
> +      --replace-fail ubi-reader "# ubi-reader"
> +  '';

These two seem like ordinary Python dependencies (i.e. not `build-system`) — `pythonRemoveDeps` should work here (if not, add a comment explaining why)
```suggestion
  pythonRemoveDeps = [
    "jefferson"
    "ubi-reader"
  ];
```
