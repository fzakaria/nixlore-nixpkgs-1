From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shellhub-agent: move to pkgs/by-name/sh/shellhub-agent
Date: Sun, 12 Nov 2023 21:19:39 +0000
Message-ID: <267102.patch.aa0eca18d9aa@nixpkgs.nixlore.dev>
In-Reply-To: <267102@nixpkgs.nixlore.dev>
References: <267102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267102/commits/aa0eca18d9aa78300c554742c4a7a54fd6a783c8
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
---
 .../networking/shellhub-agent/default.nix     | 60 -------------------
 pkgs/by-name/sh/shellhub-agent/package.nix    | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 60 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/applications/networking/shellhub-agent/default.nix
 create mode 100644 pkgs/by-name/sh/shellhub-agent/package.nix

diff --git a/pkgs/applications/networking/shellhub-agent/default.nix b/pkgs/applications/networking/shellhub-agent/default.nix
deleted file mode 100644
index 011694e3944a..000000000000
--- a/pkgs/applications/networking/shellhub-agent/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, nix-update-script
-, makeWrapper
-, openssh
-, libxcrypt
-, testers
-, shellhub-agent
-}:
-
-buildGoModule rec {
-  pname = "shellhub-agent";
-  version = "0.13.3";
-
-  src = fetchFromGitHub {
-    owner = "shellhub-io";
-    repo = "shellhub";
-    rev = "v${version}";
-    hash = "sha256-IQ51LNgQweRoH5qVaw/CiIzQXZWJ+M/4ZCGjdpR1LbY=";
-  };
-
-  modRoot = "./agent";
-
-  vendorHash = "sha256-8C+1op5tK9Anzz20gFv10Ce9YJ0s291gVe7ICvMVAH0=";
-
-  ldflags = [ "-s" "-w" "-X main.AgentVersion=v${version}" ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-
-    tests.version = testers.testVersion {
-      package = shellhub-agent;
-      command = "agent --version";
-      version = "v${version}";
-    };
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ libxcrypt ];
-
-  postInstall = ''
-    wrapProgram $out/bin/agent --prefix PATH : ${lib.makeBinPath [ openssh ]}
-  '';
-
-  meta = with lib; {
-    description =
-      "Enables easy access any Linux device behind firewall and NAT";
-    longDescription = ''
-      ShellHub is a modern SSH server for remotely accessing Linux devices via
-      command line (using any SSH client) or web-based user interface, designed
-      as an alternative to _sshd_. Think ShellHub as centralized SSH for the the
-      edge and cloud computing.
-    '';
-    homepage = "https://shellhub.io/";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ otavio ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/sh/shellhub-agent/package.nix b/pkgs/by-name/sh/shellhub-agent/package.nix
new file mode 100644
index 000000000000..011694e3944a
--- /dev/null
+++ b/pkgs/by-name/sh/shellhub-agent/package.nix
@@ -0,0 +1,60 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, nix-update-script
+, makeWrapper
+, openssh
+, libxcrypt
+, testers
+, shellhub-agent
+}:
+
+buildGoModule rec {
+  pname = "shellhub-agent";
+  version = "0.13.3";
+
+  src = fetchFromGitHub {
+    owner = "shellhub-io";
+    repo = "shellhub";
+    rev = "v${version}";
+    hash = "sha256-IQ51LNgQweRoH5qVaw/CiIzQXZWJ+M/4ZCGjdpR1LbY=";
+  };
+
+  modRoot = "./agent";
+
+  vendorHash = "sha256-8C+1op5tK9Anzz20gFv10Ce9YJ0s291gVe7ICvMVAH0=";
+
+  ldflags = [ "-s" "-w" "-X main.AgentVersion=v${version}" ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+
+    tests.version = testers.testVersion {
+      package = shellhub-agent;
+      command = "agent --version";
+      version = "v${version}";
+    };
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ libxcrypt ];
+
+  postInstall = ''
+    wrapProgram $out/bin/agent --prefix PATH : ${lib.makeBinPath [ openssh ]}
+  '';
+
+  meta = with lib; {
+    description =
+      "Enables easy access any Linux device behind firewall and NAT";
+    longDescription = ''
+      ShellHub is a modern SSH server for remotely accessing Linux devices via
+      command line (using any SSH client) or web-based user interface, designed
+      as an alternative to _sshd_. Think ShellHub as centralized SSH for the the
+      edge and cloud computing.
+    '';
+    homepage = "https://shellhub.io/";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ otavio ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b129002b5d56..b6d6f49a9c02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6365,8 +6365,6 @@ with pkgs;
 
   shell-hist = callPackage ../tools/misc/shell-hist { };
 
-  shellhub-agent = callPackage ../applications/networking/shellhub-agent { };
-
   shellclear = callPackage ../tools/security/shellclear { };
 
   shellnoob = callPackage ../tools/security/shellnoob { };
