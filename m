From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:49:26 +0000
Message-ID: <402019.rc2197789570@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.109983a4dd15@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.109983a4dd15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197789570
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/ws-protocol/package.nix b/pkgs/by-name/ws/ws-protocol/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +    # Cleanup
> +    unset(_IMPORT_PREFIX)
> +    EOF
> +
> +        # Create foxglove-websocketConfigVersion.cmake
> +        cat > $out/lib/cmake/foxglove-websocket/foxglove-websocketConfigVersion.cmake << EOF
> +    set(PACKAGE_VERSION "${finalAttrs.version}")

```suggestion
    set(PACKAGE_VERSION "$version")
```

Missed this too. Again, not required but I seem to recall this is recommended over string templates.
