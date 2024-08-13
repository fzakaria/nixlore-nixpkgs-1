From: "Gordon-BP" <gordynumberone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] undoing shell script changes
Date: Tue, 13 Aug 2024 15:08:46 +0000
Message-ID: <334410.patch.c189a02ec98e@nixpkgs.nixlore.dev>
In-Reply-To: <334410@nixpkgs.nixlore.dev>
References: <334410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334410/commits/c189a02ec98e12a56d1926238718ee1aaf4f7b6f
X-GitHub-Login: Gordon-BP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/azure-cli/query-extension-index.sh | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/tools/admin/azure-cli/query-extension-index.sh b/pkgs/tools/admin/azure-cli/query-extension-index.sh
index df6e4aff9126..ce05dc38deae 100755
--- a/pkgs/tools/admin/azure-cli/query-extension-index.sh
+++ b/pkgs/tools/admin/azure-cli/query-extension-index.sh
@@ -73,16 +73,10 @@ fi
 
 if [[ "${download:-}" == true ]]; then
     extensionFile="$(mktemp)"
-    chmod 644 "${extensionFile}"
     echo "Downloading extensions index to ${extensionFile}" >&2
     curl -fsSL "https://azcliextensionsync.blob.core.windows.net/index1/index.json" > "${extensionFile}"
 fi
 
-# The index file has this annoying "formatVersion" field after extensions that makes JSON parsing messy
-# These commands remove it and give us clean json to work with
-grep -oP '"extensions":\s*\[.*\]' "${extensionFile}" > "${extensionFile}.filtered"
-echo "{\"extensions\": $(cat "${extensionFile}.filtered")}" > "${extensionFile}.filtered"
-
 # shellcheck disable=SC2016
 jqProgram='
     def opt(f):
