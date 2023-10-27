From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/48] autoreconf: fix with __structuredAttrs
Date: Fri, 27 Oct 2023 11:34:01 +0000
Message-ID: <263773.patch.9b7d21ad2ef2@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/9b7d21ad2ef220af702d709fefc72f8071f1181e
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/autoreconf.sh | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/autoreconf.sh b/pkgs/build-support/setup-hooks/autoreconf.sh
index 6ce879ac092d..8d880456c53c 100644
--- a/pkgs/build-support/setup-hooks/autoreconf.sh
+++ b/pkgs/build-support/setup-hooks/autoreconf.sh
@@ -2,6 +2,13 @@ preConfigurePhases="${preConfigurePhases:-} autoreconfPhase"
 
 autoreconfPhase() {
     runHook preAutoreconf
-    autoreconf ${autoreconfFlags:---install --force --verbose}
+
+    if [ -z "$__structuredAttrs" ]; then
+        autoreconfFlags=(${autoreconfFlags[*]})
+    fi
+
+    defaultFlags=(--install --force --verbose)
+    autoreconf "${autoreconfFlags[@]:-"${defaultFlags[@]}"}"
+
     runHook postAutoreconf
 }
