From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpdris2-rs: init at 0.2.3
Date: Thu, 11 Jul 2024 11:44:51 +0000
Message-ID: <326294.patch.3f984c634837@nixpkgs.nixlore.dev>
In-Reply-To: <326294@nixpkgs.nixlore.dev>
References: <326294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326294/commits/3f984c6348372c8928db26bb8af1b31d09d1a2bd
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpdris2-rs/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpdris2-rs/package.nix

diff --git a/pkgs/by-name/mp/mpdris2-rs/package.nix b/pkgs/by-name/mp/mpdris2-rs/package.nix
new file mode 100644
index 000000000000..4c1edc41a672
--- /dev/null
+++ b/pkgs/by-name/mp/mpdris2-rs/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mpdris2-rs";
+  version = "0.2.3";
+
+  src = fetchFromGitHub {
+    owner = "szclsya";
+    repo = "mpdris2-rs";
+    rev = version;
+    hash = "sha256-0m1nRanzqzhu6dKDvHFX4srfBTLyh5ln6sVBWBGxxw0=";
+  };
+
+  cargoHash = "sha256-WYk9vXhgAepitO3Smv/zxYt+V+aiB786cCfOcaGruQQ=";
+
+  postInstall = ''
+    install -Dm644 misc/mpdris2-rs.service -t $out/share/systemd/user
+  '';
+
+  meta = {
+    description = "Exposing MPRIS V2.2 D-Bus interface for mpd";
+    homepage = "https://github.com/szclsya/mpdris2-rs";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ donovanglover ];
+    mainProgram = "mpdris2-rs";
+  };
+}
