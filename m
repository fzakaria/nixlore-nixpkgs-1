From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legcord: add `autoPatchElfHook` for venmic module
Date: Mon, 17 Mar 2025 10:38:43 +0000
Message-ID: <388827.c2729018512@nixpkgs.nixlore.dev>
In-Reply-To: <388827@nixpkgs.nixlore.dev>
References: <388827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388827#issuecomment-2729018512
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look, and `autoPatchelfHook` is managing to patch the binary for `venmic` correctly, but it's not put in the correct place. I see the actual `venmic` binaries for each platform in `share/lib/legcord/resources/app.asar.unpacked/node_modules/@vencord/venmic/prebuilds`, but they aren't copied by the `pnpm build` step for `electron-builder` for whatever reason.

I applied this patch to this PR, and I believe `venmic` can work with this, with no extra derivation needed.

```patch
diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
index 4fabf7b0be01..b8a3109d85a6 100644
--- a/pkgs/by-name/le/legcord/package.nix
+++ b/pkgs/by-name/le/legcord/package.nix
@@ -52,6 +52,15 @@ stdenv.mkDerivation rec {
 
     pnpm build
 
+    # Replicating the build step to copy venmic from the vendored node module manually,
+    # since the install script does not do this for whatever reason
+    mkdir ./dist
+    cp ./node_modules/@vencord/venmic/prebuilds/venmic-addon-linux-x64/node-napi-v7.node ./dist/venmic-x64.node
+    cp ./node_modules/@vencord/venmic/prebuilds/venmic-addon-linux-arm64/node-napi-v7.node ./dist/venmic-arm64.node
+
+    # Patch venmic before putting it into the ASAR archive
+    autoPatchelf ./dist
+
     npm exec electron-builder -- \
       --dir \
       -c.electronDist="${electron_34.dist}" \
```
