From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: Added update script
Date: Thu, 07 Dec 2023 16:15:17 +0000
Message-ID: <272645.c1845633443@nixpkgs.nixlore.dev>
In-Reply-To: <272645@nixpkgs.nixlore.dev>
References: <272645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272645#issuecomment-1845633443
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the script gives the following - 
```patch
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index 2f397621e589..0509ed3b6d3c 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -1,18 +1,18 @@
 { callPackage, stdenv }: builtins.mapAttrs (pname: attrs: callPackage ./generic.nix (attrs // { inherit pname; })) {
   signal-desktop = rec {
     dir = "Signal";
-    x64-linux_version = "6.40.0";
+    x64-linux_version = "6.41.0";
     aarch64-osx_version = "6.40.0";
     url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop/signal-desktop_${x64-linux_version}_amd64.deb";
     url-aarch64 = "https://github.com/0mniteck/Signal-Desktop-Mobian/raw/${aarch64-osx_version}/builds/release/signal-desktop_${aarch64-osx_version}_arm64.deb";
-    x64-linux_hash = "sha256-vyXHlycPSyEyv938IKzGM6pdERHHerx2CLY/U+WMrH4=";
+    x64-linux_hash = "sha256-DwlynyMjUVcyM6K1lSUTmG1Vgw3juJFCrVZnJa5qyXg=";
     aarch64-osx_hash = "sha256-3Pi0c+CGcJR1M4ll51m+B5PmGIcIjjlc0qa9b8rkMeU=";
 
   };
   signal-desktop-beta = rec {
     dir = "Signal Beta";
-    x64-linux_version = "6.40.0-beta.2";
+    x64-linux_version = "6.42.0-beta.1";
     url = "https://updates.signal.org/desktop/apt/pool/s/signal-desktop-beta/signal-desktop-beta_${x64-linux_version}_amd64.deb";
-    x64-linux_hash = "sha256-pfedkxbZ25DFgz+/N7ZEb9LwKrHuoMM+Zi+Tc21QPsg=";
+    x64-linux_hash = "sha256-H+7OvosWQSfEr5nXIba3ArtSgCGkUz4XLG0LkfOcudE=";
   };
 }
```
