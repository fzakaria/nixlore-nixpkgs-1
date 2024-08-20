From: "Gordon-BP" <gordynumberone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] azure-cli-extensions.ssh: init at 2.0.5
Date: Tue, 20 Aug 2024 03:44:40 +0000
Message-ID: <335979.patch.bf8c93532dac@nixpkgs.nixlore.dev>
In-Reply-To: <335979@nixpkgs.nixlore.dev>
References: <335979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335979/commits/bf8c93532dac209da9985da3cfd96bbf39379883
X-GitHub-Login: Gordon-BP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/extensions-manual.nix | 14 ++++++++++++++
 pkgs/by-name/az/azure-cli/python-packages.nix   |  2 ++
 2 files changed, 16 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/extensions-manual.nix b/pkgs/by-name/az/azure-cli/extensions-manual.nix
index 821400868ffb..318536f17fb8 100644
--- a/pkgs/by-name/az/azure-cli/extensions-manual.nix
+++ b/pkgs/by-name/az/azure-cli/extensions-manual.nix
@@ -60,6 +60,20 @@
     meta.maintainers = with lib.maintainers; [ obreitwi ];
   };
 
+  ssh = mkAzExtension rec {
+    pname = "ssh";
+    version = "2.0.5";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/ssh-${version}-py3-none-any.whl";
+    sha256 = "80c98b10d7bf1ce4005b7694aedd05c47355456775ba6125308be65fb0fefc93";
+    description = "SSH into Azure VMs using RBAC and AAD OpenSSH Certificates";
+    propagatedBuildInputs =
+      (with python3Packages; [
+        oras
+        oschmod
+      ]);
+    meta.maintainers = with lib.maintainers; [ gordon-bp ];
+  };
+
   # Removed extensions
   blockchain = throw "The 'blockchain' extension for azure-cli was deprecated upstream"; # Added 2024-04-26
   vm-repair = throw "The 'vm-repair' extension for azure-cli was deprecated upstream"; # Added 2024-08-06
diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
index 7c46ba257210..bb4bc84303e9 100644
--- a/pkgs/by-name/az/azure-cli/python-packages.nix
+++ b/pkgs/by-name/az/azure-cli/python-packages.nix
@@ -55,6 +55,8 @@ let
           msal-extensions
           msal
           msrestazure
+          oras
+          oschmod
           packaging
           paramiko
           pkginfo
