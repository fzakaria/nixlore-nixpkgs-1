From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 10 Jul 2025 13:50:00 +0000
Message-ID: <402019.rc2197791079@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.109983a4dd15@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.109983a4dd15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2197791079
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ws/ws-protocol/package.nix b/pkgs/by-name/ws/ws-protocol/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +        mkdir -p $out/lib/cmake/foxglove-websocket
> +
> +        # Create foxglove-websocketConfig.cmake
> +        cat > $out/lib/cmake/foxglove-websocket/foxglove-websocketConfig.cmake << EOF
> +    # foxglove-websocket CMake configuration file
> +
> +    # Compute installation prefix relative to this file
> +    get_filename_component(_IMPORT_PREFIX "\''${CMAKE_CURRENT_LIST_DIR}/../../.." ABSOLUTE)

I don't think that `\` is required. Could be wrong, but:

```suggestion
    get_filename_component(_IMPORT_PREFIX "''${CMAKE_CURRENT_LIST_DIR}/../../.." ABSOLUTE)
```
