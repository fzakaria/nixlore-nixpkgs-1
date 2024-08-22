From: "hwspeedy" <hwspeedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: hardinfo 0.x -> 2.x (new upstream)
Date: Thu, 22 Aug 2024 23:02:00 +0000
Message-ID: <323355.c2305888201@nixpkgs.nixlore.dev>
In-Reply-To: <323355@nixpkgs.nixlore.dev>
References: <323355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323355#issuecomment-2305888201
X-GitHub-Login: hwspeedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Changed the following:**
changed mainProgram to hardinfo2
removed the patch for distro /etc/os-release and added new patch that disables binreloc:
```
diff --git a/config.h.cmake b/config.h.cmake
index 08ae529..0a5d812 100644
--- a/config.h.cmake
+++ b/config.h.cmake
@@ -39,7 +39,7 @@
   #endif
 #endif	/* HARDINFO2_DEBUG */
 
-#define ENABLE_BINRELOC 1
+#define ENABLE_BINRELOC 0
 #define HAS_LINUX_WE 1
 
 #cmakedefine01 HAS_LIBSENSORS
```
**build & run**
running on ubuntu 20.04.4 LTS as root:
nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
./result/bin/hardinfo2

**Results**
Not tested much, but can do a full benchmark and send data (press the synchronize button).
Themes are not working - but program is started:

![image](https://github.com/user-attachments/assets/270a35cc-981b-4a3a-ab9c-3ba13bc911da)
