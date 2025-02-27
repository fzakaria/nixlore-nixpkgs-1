From: "denisfalqueto" <denisfalqueto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] applet-window-buttons6: fix build with plasma 6.3
Date: Thu, 27 Feb 2025 09:43:26 +0000
Message-ID: <384233.c2687415701@nixpkgs.nixlore.dev>
In-Reply-To: <384233@nixpkgs.nixlore.dev>
References: <384233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384233#issuecomment-2687415701
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The final commit should be only:

```
diff --git a/pkgs/kde/third-party/applet-window-buttons6/default.nix b/pkgs/kde/third-party/applet-window-buttons6/default.nix
index 282978fbc338..33ab54b180cf 100644
--- a/pkgs/kde/third-party/applet-window-buttons6/default.nix
+++ b/pkgs/kde/third-party/applet-window-buttons6/default.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "applet-window-buttons6";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "moodyhunter";
     repo = "applet-window-buttons6";
     rev = "v${version}";
-    hash = "sha256-S7JcDPo4QDqi/RtvreFNoPKwTg14bgaFGsuGSDxs5nM=";
+    hash = "sha256-HnlgBQKT99vVkl6DWqMkN8Vz+QzzZBGj5tqOJ22VkJ8=";
   };
 
   dontWrapQtApps = true;
```

Hope that helps.
