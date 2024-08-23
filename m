From: "zimward" <96021122+zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pid-fan-controller: init at 0.1.1
Date: Fri, 23 Aug 2024 19:41:29 +0000
Message-ID: <336849.patch.eb333540bcd7@nixpkgs.nixlore.dev>
In-Reply-To: <336849@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849/commits/eb333540bcd7a079de378036f06ccc37132bfe32
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/pi/pid-fan-controller/package.nix | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/pi/pid-fan-controller/package.nix

diff --git a/pkgs/by-name/pi/pid-fan-controller/package.nix b/pkgs/by-name/pi/pid-fan-controller/package.nix
new file mode 100644
index 000000000000..055cebe64921
--- /dev/null
+++ b/pkgs/by-name/pi/pid-fan-controller/package.nix
@@ -0,0 +1,29 @@
+{
+  rustPlatform,
+  fetchFromGitHub,
+  lib,
+}:
+let
+  version = "0.1.1";
+in
+rustPlatform.buildRustPackage {
+  pname = "pid-fan-controller";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "zimward";
+    repo = "pid-fan-controller";
+    rev = version;
+    hash = "sha256-ALR9Qa0AhcGyc3+7x5CEG/72+bJzhaEoIvQNL+QjldY=";
+  };
+  cargoHash = "sha256-u1Y1k1I5gRzpDHhRJZCCtMTwAvtCaIy3uXQTvmtEx5w=";
+
+  meta = {
+    description = "Service to provide closed-loop PID fan control";
+    homepage = "https://github.com/zimward/pid-fan-controller";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ zimward ];
+    platforms = lib.platforms.linux;
+    mainProgram = "pid-fan-controller";
+  };
+}
