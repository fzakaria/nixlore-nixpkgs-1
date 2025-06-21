From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensnitch: 4 digit version breaks opensnitch-ui connection
Date: Sat, 21 Jun 2025 16:17:59 +0000
Message-ID: <418773.c2993656781@nixpkgs.nixlore.dev>
In-Reply-To: <418773@nixpkgs.nixlore.dev>
References: <418773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418773#issuecomment-2993656781
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, i'll see whether the following patch fixes that:
```diff
diff --git a/ui/opensnitch/utils/__init__.py b/ui/opensnitch/utils/__init__.py
index ce5ae608..2000c0d6 100644
--- a/ui/opensnitch/utils/__init__.py
+++ b/ui/opensnitch/utils/__init__.py
@@ -283,8 +283,8 @@ class QuickHelp():
 class Utils():
     @staticmethod
     def check_versions(daemon_version):
-        lMayor, lMinor, lPatch = gui_version.split(".")
-        rMayor, rMinor, rPatch = daemon_version.split(".")
+        lMayor, lMinor, lPatch = gui_version.split(".")[:3]
+        rMayor, rMinor, rPatch = daemon_version.split(".")[:3]
         return lMayor != rMayor or (lMayor == rMayor and lMinor != rMinor)
 
     @staticmethod
```
A bit on the naive side, but it should work
