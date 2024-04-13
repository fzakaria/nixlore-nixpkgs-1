From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos-needsreboot: init at 0.1.10
Date: Sat, 13 Apr 2024 03:20:58 +0000
Message-ID: <303764.patch.d2c54b51ef49@nixpkgs.nixlore.dev>
In-Reply-To: <303764@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764/commits/d2c54b51ef49783c182293f3f472290b4c61d3ac
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-needsreboot/package.nix | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/ni/nixos-needsreboot/package.nix

diff --git a/pkgs/by-name/ni/nixos-needsreboot/package.nix b/pkgs/by-name/ni/nixos-needsreboot/package.nix
new file mode 100644
index 000000000000..f96b6b95bbff
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-needsreboot/package.nix
@@ -0,0 +1,26 @@
+{ fetchFromGitHub
+, lib
+, rustPlatform
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "nixos-needsreboot";
+  version = "0.1.10";
+
+  src = fetchFromGitHub {
+    owner = "thefossguy";
+    repo = "nixos-needsreboot";
+    rev = version;
+    hash = "sha256-0MpqqkkpTMiq5xgzSOqBZMLUfVhtfEfRXWZzt2tqRKI=";
+  };
+
+  cargoHash = "sha256-LzO1kkrpWTjLnqs0HH5AIFLOZxtg0kUDIqXCVKSqsAc=";
+
+  meta = with lib; {
+    description = "Determine if you need to reboot your NixOS machine";
+    homepage = "https://github.com/thefossguy/nixos-needsreboot";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ thefossguy ];
+    mainProgram = "nixos-needsreboot";
+  };
+}
