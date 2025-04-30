From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsupermesh: init at 2025.3.0
Date: Wed, 30 Apr 2025 18:06:06 +0000
Message-ID: <403098.rc2069206544@nixpkgs.nixlore.dev>
In-Reply-To: <403098.patch.7a5080241174@nixpkgs.nixlore.dev>
References: <403098@nixpkgs.nixlore.dev> <403098.patch.7a5080241174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403098#discussion_r2069206544
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsupermesh/package.nix b/pkgs/by-name/li/libsupermesh/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  doCheck = true;
> +
> +  meta = {
> +    homepage = "https://github.com/firedrakeproject/libsupermesh";
> +    description = "Parallel supermeshing library";
> +    changelog = "https://github.com/firedrakeproject/libsupermesh/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.lgpl2Plus;
> +    maintainers = with lib.maintainers; [ qbisi ];

Based upon 
https://github.com/firedrakeproject/libsupermesh/blob/09af7c9a3beefc715fbdc23e46fdc96da8169ff6/CMakeLists.txt#L173

Any other references, it seems it only supports Linux and Darwin. So a 
```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
    maintainers = with lib.maintainers; [ qbisi ];
```
may be warranted.
