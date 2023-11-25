From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hanko: init at 0.9.0
Date: Sat, 25 Nov 2023 10:47:44 +0000
Message-ID: <269840.patch.9067b8994e64@nixpkgs.nixlore.dev>
In-Reply-To: <269840@nixpkgs.nixlore.dev>
References: <269840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269840/commits/9067b8994e649c6443b312ba17b62da104343656
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hanko/package.nix | 44 +++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/ha/hanko/package.nix

diff --git a/pkgs/by-name/ha/hanko/package.nix b/pkgs/by-name/ha/hanko/package.nix
new file mode 100644
index 000000000000..b4b45cb7d79c
--- /dev/null
+++ b/pkgs/by-name/ha/hanko/package.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "hanko";
+  version = "0.9.0";
+
+  src = "${fetchFromGitHub {
+    owner = "teamhanko";
+    repo = "hanko";
+    rev = "backend/v${version}";
+    hash = "sha256-TCbMejq1kVjju+yUtUen+TbqM1vbBa5XZyjqnZXTa1I=";
+  }}/backend";
+
+  vendorHash = "sha256-G9QehqeFAlKK3r+YsoEVj+o6yFo7FQ9O4JzcbJjUOM4=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  # instead of the go generate script that uses git
+  preBuild = ''
+    echo ${version} > build_info/version.txt
+  '';
+
+  postInstall = ''
+    mv $out/bin/backend $out/bin/hanko
+  '';
+
+  # requires socket connection
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Auth and user management for the passkey era";
+    homepage = "https://github.com/teamhanko/hanko/";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ dit7ya ];
+    mainProgram = "hanko";
+    platforms = platforms.all;
+  };
+}
