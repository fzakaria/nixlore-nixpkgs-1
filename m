From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_32-bin, electron-chromedriver_32: 32.3.2 -> 32.3.3
Date: Wed, 05 Mar 2025 12:02:34 +0000
Message-ID: <387264.c2700734675@nixpkgs.nixlore.dev>
In-Reply-To: <387264@nixpkgs.nixlore.dev>
References: <387264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387264#issuecomment-2700734675
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should do:

```diff
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index a664ae6b9f69..530ba875ec63 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -726,7 +726,7 @@ let
         # Disable PGO because the profile data requires a newer compiler version (LLVM 14 isn't sufficient):
         chrome_pgo_phase = 0;
         clang_base_path = "${llvmCcAndBintools}";
-        ${chromiumVersionAtLeast "134" then "use_qt5" else "use_qt"} = false;
+        ${if (chromiumVersionAtLeast "134") then "use_qt5" else "use_qt"} = false;
         # To fix the build as we don't provide libffi_pic.a
         # (ld.lld: error: unable to find library -l:libffi_pic.a):
         use_system_libffi = true;
