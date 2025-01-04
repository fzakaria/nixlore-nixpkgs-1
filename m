From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] magnetophonDSP.VoiceOfFaust: fix strictDeps build, disable PIE
Date: Sat, 04 Jan 2025 22:08:15 +0000
Message-ID: <370993.patch.571db1ae4a17@nixpkgs.nixlore.dev>
In-Reply-To: <370993@nixpkgs.nixlore.dev>
References: <370993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370993/commits/571db1ae4a174e3ce709137fc4ef19758735b99f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/magnetophonDSP/VoiceOfFaust/default.nix           | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix b/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix
index 983e3924f815..50a5aa29af4e 100644
--- a/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix
+++ b/pkgs/applications/audio/magnetophonDSP/VoiceOfFaust/default.nix
@@ -27,11 +27,15 @@ stdenv.mkDerivation rec {
 
   pitchTracker = puredata-with-plugins plugins;
 
-  buildInputs = [
+  nativeBuildInputs = [
     faust2jack
     faust2lv2
   ];
 
+  # ld: crtbegin.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a PIE object
+  # ld: failed to set dynamic section sizes: bad value
+  hardeningDisable = [ "pie" ];
+
   enableParallelBuilding = true;
 
   dontWrapQtApps = true;
