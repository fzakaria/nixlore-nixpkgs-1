From: "Tert0" <Tert0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pavolctld: init at 1.0.1
Date: Tue, 11 Feb 2025 12:34:06 +0000
Message-ID: <381074.c2650691755@nixpkgs.nixlore.dev>
In-Reply-To: <381074@nixpkgs.nixlore.dev>
References: <381074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381074#issuecomment-2650691755
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some suggestions:
```diff
diff --git a/pkgs/by-name/pa/pavolctld/package.nix b/pkgs/by-name/pa/pavolctld/package.nix
index 35b0b6850045..89271854ae70 100644
--- a/pkgs/by-name/pa/pavolctld/package.nix
+++ b/pkgs/by-name/pa/pavolctld/package.nix
@@ -1,28 +1,30 @@
 {
   lib,
-  fetchzip,
-  libpulseaudio,
   stdenv,
+  fetchgit,
+  libpulseaudio,
 }:

 stdenv.mkDerivation rec {
   pname = "pavolctld";
   version = "1.0.1";

-  src = fetchzip {
-    url = "https://git.tjkeller.xyz/${pname}/snapshot/${pname}-${version}.tar.xz";
-    sha256 = "sha256-nmN8bQKQNGpCGvHQnZK9YQgB80SxRSds0V9Y7h/Guh8=";
+  src = fetchgit {
+    url = "https://git.tjkeller.xyz/pavolctld";
+    tag = "v${version}";
+    hash = "sha256-nmN8bQKQNGpCGvHQnZK9YQgB80SxRSds0V9Y7h/Guh8=";
   };

   buildInputs = [ libpulseaudio ];

   installFlags = [ "PREFIX=$(out)" ];

-  meta = with lib; {
-    description = "A minimal volume control/monitoring daemon for PulseAudio and PipeWire";
+  meta = {
+    description = "Minimal volume control/monitoring daemon for PulseAudio and PipeWire";
     homepage = "https://tjkeller.xyz/projects/pavolctld";
-    platforms = platforms.linux;
-    license = licenses.mit;
-    maintainers = [ maintainers.tjkeller ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.tjkeller ];
+    mainProgram = "pavolctld";
   };
 }
```
