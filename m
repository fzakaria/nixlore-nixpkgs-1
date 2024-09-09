From: "Antonio Yang" <yanganto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] leftwm-theme: init at unstable-2022-12-24
Date: Mon, 09 Sep 2024 13:08:05 +0000
Message-ID: <340774.patch.5a055d46a489@nixpkgs.nixlore.dev>
In-Reply-To: <340774@nixpkgs.nixlore.dev>
References: <340774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340774/commits/5a055d46a4896484991d32d523056c33f98d3824
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf36cc3e54300c24de8f825b80f0a541b8856753)
---
 .../leftwm/leftwm-theme/default.nix           | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix

diff --git a/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix b/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix
new file mode 100644
index 000000000000..d3b42001f629
--- /dev/null
+++ b/pkgs/applications/window-managers/leftwm/leftwm-theme/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, lib, fetchFromGitHub, rustPlatform, openssl, pkg-config }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "leftwm-theme";
+  version = "unstable-2022-12-24";
+
+  src = fetchFromGitHub {
+    owner = "leftwm";
+    repo = pname;
+    rev = "7f2292f91f31d14a30d49372198c0e7cbe183223";
+    sha256 = "sha256-tYT1eT7Rbs/6zZcl9eWsOA651dUGoXc7eRtVK8fn610=";
+  };
+
+  cargoSha256 = "sha256-3ZwVmyLvDq2z1FEqNuBlEgJLQ9KwcWj/jRlPNCNjCE4=";
+
+  checkFlags = [
+    # direct writing /tmp
+    "--skip=models::config::test::test_config_new"
+    # with network access when testing
+    "--skip=operations::update::test::test_update_repos"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  meta = with lib; {
+    broken = (stdenv.isLinux && stdenv.isAarch64);
+    description = "A theme manager for LeftWM";
+    homepage = "https://github.com/leftwm/leftwm-theme";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ yanganto ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c10a49a69aa1..e1c6380b4bf4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -31565,6 +31565,8 @@ with pkgs;
 
   leftwm-config = callPackage ../applications/window-managers/leftwm/leftwm-config { };
 
+  leftwm-theme = callPackage ../applications/window-managers/leftwm/leftwm-theme { };
+
   levant = callPackage ../applications/networking/cluster/levant { };
 
   lwm = callPackage ../applications/window-managers/lwm { };
