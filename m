From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rustPlatform.cargoSetupHook: do less writes to generate cargo config
Date: Thu, 24 Apr 2025 00:53:46 +0000
Message-ID: <401281.patch.42ba89a34509@nixpkgs.nixlore.dev>
In-Reply-To: <401281@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281/commits/42ba89a34509130dc42d80064e6ebaaf4b36d83c
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can reproduce the intended behavior with a useful use of `cat`. ;)
---
 pkgs/build-support/rust/hooks/cargo-setup-hook.sh | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
index 1c779a6541d8..59432b5af376 100644
--- a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
@@ -27,15 +27,13 @@ cargoSetupPostUnpackHook() {
       config=@defaultConfig@
     fi;
 
-    tmp_config=$(mktemp)
-    substitute $config $tmp_config \
-      --subst-var-by vendor "$cargoDepsCopy"
-    cat ${tmp_config} >> .cargo/config.toml
-
-    cat >> .cargo/config.toml <<'EOF'
+    cat "$config" - >> .cargo/config.toml <<'EOF'
     @cargoConfig@
 EOF
 
+    substituteInPlace .cargo/config.toml \
+      --subst-var-by vendor "$cargoDepsCopy"
+
     echo "Finished cargoSetupPostUnpackHook"
 }
 
