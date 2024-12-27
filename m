From: "CUB3D" <CUB3D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.qemu-user segfaults on startup on arm64
Date: Fri, 27 Dec 2024 17:47:42 +0000
Message-ID: <366902.c2563907355@nixpkgs.nixlore.dev>
In-Reply-To: <366902@nixpkgs.nixlore.dev>
References: <366902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366902#issuecomment-2563907355
X-GitHub-Login: CUB3D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I don't know why, disabling PIE for the qemu binaries seems to fix the problem temporarily:
```diff
diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 4e089a5c0..ff6eb6aa8 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -207,6 +207,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional (!pluginsSupport) "--disable-plugins"
     ++ lib.optional (!enableBlobs) "--disable-install-blobs"
     ++ lib.optional userOnly "--disable-system"
+    ++ lib.optional userOnly "--disable-pie"
     ++ lib.optional stdenv.hostPlatform.isStatic "--static";
 
   dontWrapGApps = true;
```
With this I can run x86 binaries on arm64 again. Not an acceptible solution to pr, but a useful datapoint.
