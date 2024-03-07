From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ioq3-scion: init at unstable-2024-01-30
Date: Thu, 07 Mar 2024 19:48:30 +0000
Message-ID: <294118.patch.f90fcd31eeb5@nixpkgs.nixlore.dev>
In-Reply-To: <294118@nixpkgs.nixlore.dev>
References: <294118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294118/commits/f90fcd31eeb587950dc9fcdf04e7fbaa80328bcc
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/io/ioq3-scion/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/io/ioq3-scion/package.nix

diff --git a/pkgs/by-name/io/ioq3-scion/package.nix b/pkgs/by-name/io/ioq3-scion/package.nix
new file mode 100644
index 000000000000..83c19316ca62
--- /dev/null
+++ b/pkgs/by-name/io/ioq3-scion/package.nix
@@ -0,0 +1,18 @@
+{ ioquake3, fetchFromGitHub, pan-bindings, libsodium, lib }:
+ioquake3.overrideAttrs (old: {
+  pname = "ioq3-scion";
+  version = "unstable-2024-01-30";
+  buildInputs = old.buildInputs ++ [
+    pan-bindings
+    libsodium];
+  src = fetchFromGitHub {
+    owner = "lschulz";
+    repo = "ioq3-scion";
+    rev = "a92e7e251c8d792d43a51c45041540ebba2bee2b";
+    hash = "sha256-OsC2LkTJjR/qvZYGhKwtu5is3VoMwWzsqDeglqfXxSQ=";
+  };
+  meta = {
+    description = "ioquake3 with support for path aware networking";
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+  };
+})
