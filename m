From: "Tim Keller" <tjk@tjkeller.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pavolctld: init at 1.0.1
Date: Tue, 11 Feb 2025 05:02:04 +0000
Message-ID: <381074.patch.1658034b618c@nixpkgs.nixlore.dev>
In-Reply-To: <381074@nixpkgs.nixlore.dev>
References: <381074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381074/commits/1658034b618c5946582b5b8e0743168821a7f08b
X-GitHub-Login: tjkeller-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pavolctld/package.nix | 30 +++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/pa/pavolctld/package.nix

diff --git a/pkgs/by-name/pa/pavolctld/package.nix b/pkgs/by-name/pa/pavolctld/package.nix
new file mode 100644
index 000000000000..f024e71aabd9
--- /dev/null
+++ b/pkgs/by-name/pa/pavolctld/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  libpulseaudio,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pavolctld";
+  version = "1.0.1";
+
+  src = fetchgit {
+    url = "https://git.tjkeller.xyz/pavolctld";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-nmN8bQKQNGpCGvHQnZK9YQgB80SxRSds0V9Y7h/Guh8=";
+  };
+
+  buildInputs = [ libpulseaudio ];
+
+  installFlags = [ "PREFIX=$(out)" ];
+
+  meta = {
+    description = "Minimal volume control/monitoring daemon for PulseAudio and PipeWire";
+    homepage = "https://tjkeller.xyz/projects/pavolctld";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.tjkeller ];
+    mainProgram = "pavolctld";
+  };
+})
