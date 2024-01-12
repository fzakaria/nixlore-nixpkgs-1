From: "Nicolas Goudry" <goudry.nicolas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ory: init at 0.3.1
Date: Fri, 12 Jan 2024 08:50:46 +0000
Message-ID: <280463.patch.e8b1befd13f5@nixpkgs.nixlore.dev>
In-Reply-To: <280463@nixpkgs.nixlore.dev>
References: <280463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280463/commits/e8b1befd13f5b37e2c085728af7c551014cd87b1
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/ory/default.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/admin/ory/default.nix

diff --git a/pkgs/tools/admin/ory/default.nix b/pkgs/tools/admin/ory/default.nix
new file mode 100644
index 000000000000..e65e1eb3ce6f
--- /dev/null
+++ b/pkgs/tools/admin/ory/default.nix
@@ -0,0 +1,29 @@
+{ buildGoModule, fetchFromGitHub, lib }:
+
+buildGoModule rec {
+  pname = "ory";
+  version = "0.3.1";
+  vendorHash = "sha256-H1dM/r7gJvjnexQwlA4uhJ7rUH15yg4AMRW/f0k1Ixw=";
+
+  src = fetchFromGitHub {
+    owner = "ory";
+    repo = "cli";
+    rev = "v${version}";
+    hash = "sha256-dO595NzdkVug955dqji/ttAPb+sMGLxJftXHzHA37Lo=";
+  };
+
+  doCheck = false;
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/ory
+    rm $out/bin/{clidoc,e2e}
+  '';
+
+  meta = with lib; {
+    description = "CLI tool to manage and configure Ory Network projects";
+    homepage = "https://github.com/ory/cli";
+    license = licenses.asl20;
+    mainProgram = "ory";
+    maintainers = with maintainers; [ nicolas-goudry ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad4db1497a82..a351acdbeb9c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42039,4 +42039,6 @@ with pkgs;
   insulator2 = callPackage ../applications/misc/insulator2 {};
 
   animdl = python3Packages.callPackage ../applications/video/animdl { };
+
+  ory = callPackage ../tools/admin/ory { };
 }
