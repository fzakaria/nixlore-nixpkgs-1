From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chatd: init at 1.1.2
Date: Mon, 08 Jul 2024 15:05:11 +0000
Message-ID: <325099.rc1668816174@nixpkgs.nixlore.dev>
In-Reply-To: <325099.patch.a7ef773882fa@nixpkgs.nixlore.dev>
References: <325099@nixpkgs.nixlore.dev> <325099.patch.a7ef773882fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325099#discussion_r1668816174
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatd/package.nix b/pkgs/by-name/ch/chatd/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    find $out/share/chatd/node_modules -name '*.pdb' -delete
> +    find $out/share/chatd/node_modules -name '*.pdb' -delete
> +    rm -rf ${lib.concatStringsSep " " ([]
> +    ++ (lib.optional (!stdenv.isx86_64) "$out/share/chatd/node_modules/onnxruntime-node/bin/napi-v3/*/x64")
> +    ++ (lib.optional (!stdenv.isAarch64) "$out/share/chatd/node_modules/onnxruntime-node/bin/napi-v3/*/arm64")
> +    ++ (lib.optional (!stdenv.isDarwin) "$out/share/chatd/node_modules/onnxruntime-node/bin/napi-v3/darwin")
> +    ++ (lib.optional (!stdenv.isLinux) "$out/share/chatd/node_modules/onnxruntime-node/bin/napi-v3/linux")
> +    )}

```suggestion
    rm -rf ${lib.concatStringsSep " " (
      lib.optional (!stdenv.isx86_64) "$out/share/chatd/node_modules/onnxruntime-node/bin/napi-v3/*/x64"
      ++ lib.optional (!stdenv.isAarch64) "$out/share/chatd/node_modules/onnxruntime-node/bin/napi-v3/*/arm64"
      ++ lib.optional (!stdenv.isDarwin) "$out/share/chatd/node_modules/onnxruntime-node/bin/napi-v3/darwin"
      ++ lib.optional (!stdenv.isLinux) "$out/share/chatd/node_modules/onnxruntime-node/bin/napi-v3/linux"
    )}
```
