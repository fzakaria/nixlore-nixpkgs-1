From: "humemm" <75555696+humemm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fallback to driver version in setup.py
Date: Fri, 20 Sep 2024 23:29:45 +0000
Message-ID: <343383.patch.4ea2fb959731@nixpkgs.nixlore.dev>
In-Reply-To: <343383@nixpkgs.nixlore.dev>
References: <343383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343383/commits/4ea2fb959731dde839000576491a88c0456bd512
X-GitHub-Login: humemm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/playwright/update.sh | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/playwright/update.sh b/pkgs/development/python-modules/playwright/update.sh
index 243d9e8f6fdc..dd95233a253e 100755
--- a/pkgs/development/python-modules/playwright/update.sh
+++ b/pkgs/development/python-modules/playwright/update.sh
@@ -16,14 +16,14 @@ all_driver_versions=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s https://
 # Find the latest driver version that matches the major.minor of playwright-python
 driver_version=$(echo "$all_driver_versions" | grep "^${python_major_minor}" | sort -V | tail -n 1)
 
-# Fallback to the latest version if no match is found (optional)
-if [[ -z "$driver_version" ]]; then
-  driver_version=$(curl ${GITHUB_TOKEN:+" -u \":$GITHUB_TOKEN\""} -s https://api.github.com/repos/microsoft/playwright/releases/latest | jq -r '.tag_name | sub("^v"; "")')
-fi
-
 # URL for the setup.py of the python version
 setup_py_url="https://github.com/microsoft/playwright-python/raw/v${python_version}/setup.py"
 
+# Fallback to setup_py driver version
+if [[ -z "$driver_version" ]]; then
+  driver_version=$(curl -Ls "$setup_py_url" | grep '^driver_version =' | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+')
+fi
+
 # TODO: skip if update-source-version reported the same version
 update-source-version playwright-driver "$driver_version"
 update-source-version python3Packages.playwright "$python_version"
@@ -35,8 +35,6 @@ repo_url_prefix="https://github.com/microsoft/playwright/raw"
 temp_dir=$(mktemp -d)
 trap 'rm -rf "$temp_dir"' EXIT
 
-
-
 # update binaries of browsers, used by playwright.
 replace_sha() {
   sed -i "s|$2 = \".\{44,52\}\"|$2 = \"$3\"|" "$1"
