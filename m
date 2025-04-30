From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsupermesh: init at 2025.3.0
Date: Wed, 30 Apr 2025 18:44:04 +0000
Message-ID: <403098.rc2069258102@nixpkgs.nixlore.dev>
In-Reply-To: <403098.patch.7a5080241174@nixpkgs.nixlore.dev>
References: <403098@nixpkgs.nixlore.dev> <403098.patch.7a5080241174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403098#discussion_r2069258102
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libsupermesh/default.nix b/pkgs/development/python-modules/libsupermesh/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/firedrakeproject/libsupermesh";
> +    description = "Parallel supermeshing library";
> +    changelog = "https://github.com/firedrakeproject/libsupermesh/releases/tag/${src.tag}";
> +    license = lib.licenses.lgpl2Plus;
> +    maintainers = with lib.maintainers; [ qbisi ];
> +  };

```suggestion
  meta = pkgs.libsupermesh.meta // {
    maintainers = with lib.maintainers; [ qbisi ];
  };
```
