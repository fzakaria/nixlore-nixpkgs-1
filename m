From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.constantdict: init at 2025.1.1; python312Packages.codepy: 2019.1 -> 2025.1; python312Packages.loopy: 2024.1 -> 2025.1
Date: Sun, 04 May 2025 10:49:22 +0000
Message-ID: <403091.c2849140700@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091#issuecomment-2849140700
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index 0f082d334819..e90681c0e9ba 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -67,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CLANG" "${clangWrapped}/bin/clang")
     (lib.cmakeFeature "CLANGXX" "${clangWrapped}/bin/clang++")
     (lib.cmakeFeature "LLC_HOST_CPU" "generic")
+    (lib.cmakeFeature "CLANG_MARCH_FLAG" "-march=")
   ];

   nativeBuildInputs = [
```

This *seems* to fix it.
