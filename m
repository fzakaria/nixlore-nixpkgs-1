From: "Faye Duxovni" <duxovni@duxovni.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updateAutotoolsGnuConfigScriptsHook: handle paths containing whitespace properly
Date: Tue, 02 Jan 2024 04:11:12 +0000
Message-ID: <278185.patch.046bfe6e1fb1@nixpkgs.nixlore.dev>
In-Reply-To: <278185@nixpkgs.nixlore.dev>
References: <278185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278185/commits/046bfe6e1fb13f47d05b4aa3b8a9c7ada1db9137
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/update-autotools-gnu-config-scripts.sh       | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh b/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh
index ebd3afa05d94..4b5d774c8821 100644
--- a/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh
+++ b/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh
@@ -3,8 +3,11 @@ preConfigurePhases+=" updateAutotoolsGnuConfigScriptsPhase"
 updateAutotoolsGnuConfigScriptsPhase() {
     if [ -n "${dontUpdateAutotoolsGnuConfigScripts-}" ]; then return; fi
 
+    trap "$(shopt -p globstar)" RETURN
+    shopt -s globstar
+
     for script in config.sub config.guess; do
-        for f in $(find . -type f -name "$script"); do
+        for f in **/"$script"; do
             echo "Updating Autotools / GNU config script to a newer upstream version: $f"
             cp -f "@gnu_config@/$script" "$f"
         done
