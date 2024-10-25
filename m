From: "ArchercatNEO" <tururu.pompella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot_4: compile with BuildID
Date: Fri, 25 Oct 2024 18:33:53 +0000
Message-ID: <351246.patch.58c79d502fff@nixpkgs.nixlore.dev>
In-Reply-To: <351246@nixpkgs.nixlore.dev>
References: <351246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351246/commits/58c79d502fffe9482120bf49528ea44f92642795
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

separateDebugInfo requires binaries to be compiled with a build id to work but godot4 does not compile with it, add the linker flag to do so.
---
 pkgs/by-name/go/godot_4/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/go/godot_4/package.nix b/pkgs/by-name/go/godot_4/package.nix
index 64267cd63218..458363dddcc4 100644
--- a/pkgs/by-name/go/godot_4/package.nix
+++ b/pkgs/by-name/go/godot_4/package.nix
@@ -122,6 +122,8 @@ let
       x11 = withX11; # Compile with X11 support
 
       module_mono_enabled = withMono;
+
+      linkflags = "-Wl,--build-id";
     };
 
     enableParallelBuilding = true;
