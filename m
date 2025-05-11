From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanoboyadvance: Build the Darwin app bundle
Date: Sun, 11 May 2025 15:09:22 +0000
Message-ID: <353773.r2831426445@nixpkgs.nixlore.dev>
In-Reply-To: <353773@nixpkgs.nixlore.dev>
References: <353773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353773#pullrequestreview-2831426445
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please apply the following changes:

```patch
-    ++ lib.optionals stdenv.isDarwin [
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       (lib.cmakeBool "MACOS_BUILD_APP_BUNDLE" true)
       (lib.cmakeBool "MACOS_BUNDLE_QT" false)
     ];

+  # make the app runnable from the terminal or via `nix run`
+  postInstall = lib.optionals stdenv.hostPlatform.isDarwin ''
+    mkdir -p "$out/bin"
+    ln -s "$out/Applications/NanoBoyAdvance.app/Contents/MacOS/NanoBoyAdvance" "$out/bin/NanoBoyAdvance"
+  '';
+
```

Note: `stdenv.is*` has been deprecated in favour of `stdenv.hostPlatform.is*`
Note: `nix run .#nanoboyadvance` would look at `meta.mainProgram` and try to run a binary named that in `$out/bin/`
