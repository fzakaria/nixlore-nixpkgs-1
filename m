From: "Gordon-BP" <gordynumberone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Updating azure-cli extensions and extension version numbers
Date: Tue, 13 Aug 2024 15:08:45 +0000
Message-ID: <334410.patch.db15c3cf9c63@nixpkgs.nixlore.dev>
In-Reply-To: <334410@nixpkgs.nixlore.dev>
References: <334410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334410/commits/db15c3cf9c63fb47c254ad14b4b3171b4d5a9399
X-GitHub-Login: Gordon-BP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/azure-cli/extensions-generated.nix | 7 +++++++
 pkgs/tools/admin/azure-cli/query-extension-index.sh | 8 +++++++-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/azure-cli/extensions-generated.nix b/pkgs/tools/admin/azure-cli/extensions-generated.nix
index 8e872e7bba25..049fbb4daa0f 100644
--- a/pkgs/tools/admin/azure-cli/extensions-generated.nix
+++ b/pkgs/tools/admin/azure-cli/extensions-generated.nix
@@ -839,6 +839,13 @@
     sha256 = "ab19142c9a2e06190b6dac272d8cf29e179c9e283f965f8e3a4d29275b847ce5";
     description = "Microsoft Azure Command-Line Tools SiteRecovery Extension";
   };
+  ssh = mkAzExtension rec {
+    pname = "ssh";
+    version = "1.1.3";
+    url = "https://azcliprod.blob.core.windows.net/cli-extensions/ssh-${version}-py3-none-any.whl";
+    sha256 = "7cc245377b2a287b6ca4d2b47119ee48a1c5aa18443db00e6ea0e071825f7adf";
+    description = "SSH into Azure VMs using RBAC and AAD OpenSSH Certificates";
+  };
   spring = mkAzExtension rec {
     pname = "spring";
     version = "1.19.3";
diff --git a/pkgs/tools/admin/azure-cli/query-extension-index.sh b/pkgs/tools/admin/azure-cli/query-extension-index.sh
index 8dbd45ce937e..df6e4aff9126 100755
--- a/pkgs/tools/admin/azure-cli/query-extension-index.sh
+++ b/pkgs/tools/admin/azure-cli/query-extension-index.sh
@@ -73,10 +73,16 @@ fi
 
 if [[ "${download:-}" == true ]]; then
     extensionFile="$(mktemp)"
+    chmod 644 "${extensionFile}"
     echo "Downloading extensions index to ${extensionFile}" >&2
     curl -fsSL "https://azcliextensionsync.blob.core.windows.net/index1/index.json" > "${extensionFile}"
 fi
 
+# The index file has this annoying "formatVersion" field after extensions that makes JSON parsing messy
+# These commands remove it and give us clean json to work with
+grep -oP '"extensions":\s*\[.*\]' "${extensionFile}" > "${extensionFile}.filtered"
+echo "{\"extensions\": $(cat "${extensionFile}.filtered")}" > "${extensionFile}.filtered"
+
 # shellcheck disable=SC2016
 jqProgram='
     def opt(f):
@@ -160,4 +166,4 @@ jq -r \
     --arg extName "${extName:-}" \
     --arg nix "${nix:-}" \
     --arg requirements "${requirements:-}" \
-    "$jqProgram" "${extensionFile}"
+    "$jqProgram" "${extensionFile}.filtered"
