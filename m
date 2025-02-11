From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! gopass-jsonapi: add native messaging manifest
Date: Tue, 11 Feb 2025 10:26:40 +0000
Message-ID: <381123.patch.07d57afa9f21@nixpkgs.nixlore.dev>
In-Reply-To: <381123@nixpkgs.nixlore.dev>
References: <381123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381123/commits/07d57afa9f217ad5e08cbd9f4f40dc5fec0c1227
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gopass-jsonapi/browser-jsonapi-wrapper.sh |  4 +
 .../browsers-jsonapi-wrapper.sh               |  4 -
 pkgs/by-name/go/gopass-jsonapi/package.nix    | 73 ++++++++-----------
 3 files changed, 36 insertions(+), 45 deletions(-)
 create mode 100755 pkgs/by-name/go/gopass-jsonapi/browser-jsonapi-wrapper.sh
 delete mode 100755 pkgs/by-name/go/gopass-jsonapi/browsers-jsonapi-wrapper.sh

diff --git a/pkgs/by-name/go/gopass-jsonapi/browser-jsonapi-wrapper.sh b/pkgs/by-name/go/gopass-jsonapi/browser-jsonapi-wrapper.sh
new file mode 100755
index 000000000000..361215b2cfe8
--- /dev/null
+++ b/pkgs/by-name/go/gopass-jsonapi/browser-jsonapi-wrapper.sh
@@ -0,0 +1,4 @@
+#!/bin/sh
+set -eu
+export GPG_TTY=$(tty)
+exec @OUT@/bin/gopass-jsonapi listen
diff --git a/pkgs/by-name/go/gopass-jsonapi/browsers-jsonapi-wrapper.sh b/pkgs/by-name/go/gopass-jsonapi/browsers-jsonapi-wrapper.sh
deleted file mode 100755
index 361215b2cfe8..000000000000
--- a/pkgs/by-name/go/gopass-jsonapi/browsers-jsonapi-wrapper.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-#!/bin/sh
-set -eu
-export GPG_TTY=$(tty)
-exec @OUT@/bin/gopass-jsonapi listen
diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
index 8c24b2ca0c7f..c8ac712834e1 100644
--- a/pkgs/by-name/go/gopass-jsonapi/package.nix
+++ b/pkgs/by-name/go/gopass-jsonapi/package.nix
@@ -24,36 +24,6 @@ let
     slimjet = "$out/etc/opt/slimjet/native-messaging-hosts/com.justwatch.gopass.json";
   };
 
-  createNativeMessagingManifest =
-    {
-      browser,
-      manifestPath ? manifestPaths.${browser},
-      gopass_jsonapi ? "$out/bin/gopass-jsonapi",
-      script ? "$out/lib/gopass/browsers-jsonapi-wrapper.sh",
-    }:
-    ''
-      # The options after `--print=false` are of no effect, but if missing
-      # `gopass-jsonapi configure` will ask for them. (`--libpath` and `--global`
-      # are overriden by `--manifest-path`. `--libpath` is only used to
-      # compute Firefox's global manifest path. See
-      # https://github.com/gopasspw/gopass-jsonapi/blob/v1.15.15/setup_others.go#L33-L46)
-      #
-      # `gopass-jsonapi configure` ask for confirmation before writing any files,
-      # `echo y` gives it.
-      # Prepend $PATH so we can run gopass-jsonapi before wrapProgram in postFixup.
-      echo y | PATH="${gopass.wrapperPath}:$PATH" ${gopass_jsonapi} configure \
-        --browser ${browser} \
-        --path "$(dirname ${script})" \
-        --manifest-path ${manifestPath} \
-        --print=false \
-        --global \
-        --libpath /var/empty
-      # Remove gopass_wrapper.sh and use custom script.
-      rm "$(dirname ${script})"/gopass_wrapper.sh
-      ${jq}/bin/jq --arg script ${script} '.path = $script' ${manifestPath} > ${manifestPath}.tmp
-      mv ${manifestPath}.tmp ${manifestPath}
-    '';
-
 in
 buildGoModule rec {
   pname = "gopass-jsonapi";
@@ -92,18 +62,39 @@ buildGoModule rec {
     export HOME=$(mktemp -d)
     ${gnupg}/bin/gpg --batch --passphrase "" --quick-generate-key "user <user@localhost>"
     ${gopass}/bin/gopass setup --name "user" --email "user@localhost"
-    ${lib.concatMapStrings (browser: createNativeMessagingManifest { inherit browser; }) [
-      "firefox"
-      "chrome"
-      "chromium"
-      "brave"
-      "vivaldi"
-      "iridium"
-      "slimjet"
-    ]}
-    substitute ${./browsers-jsonapi-wrapper.sh} $out/lib/gopass/browsers-jsonapi-wrapper.sh \
+
+    ${lib.concatMapStrings (
+      browser:
+      let
+        manifestPath = manifestPaths.${browser};
+      in
+      # The options after `--print=false` are of no effect, but if missing
+      # `gopass-jsonapi configure` will ask for them. (`--libpath` and `--global`
+      # are overriden by `--manifest-path`. `--libpath` is only used to
+      # compute Firefox's global manifest path. See
+      # https://github.com/gopasspw/gopass-jsonapi/blob/v1.15.15/setup_others.go#L33-L46)
+      #
+      # `gopass-jsonapi configure` ask for confirmation before writing any files,
+      # `echo y` gives it.
+      # Prepend $PATH so we can run gopass-jsonapi before wrapProgram in postFixup.
+      ''
+        echo y | PATH="${gopass.wrapperPath}:$PATH" $out/bin/gopass-jsonapi configure \
+          --browser ${browser} \
+          --path $out/lib/gopass \
+          --manifest-path ${manifestPath} \
+          --print=false \
+          --global \
+          --libpath /var/empty
+        # replace gopass_wrapper.sh with ./browser-jsonapi-wrapper.sh
+        rm $out/lib/gopass/gopass_wrapper.sh
+        ${jq}/bin/jq --arg script $out/lib/gopass/browser-jsonapi-wrapper.sh \
+          '.path = $script' ${manifestPath} > ${manifestPath}.tmp
+        mv ${manifestPath}.tmp ${manifestPath}
+      ''
+    ) (builtins.attrNames manifestPaths)}
+    substitute ${./browser-jsonapi-wrapper.sh} $out/lib/gopass/browser-jsonapi-wrapper.sh \
       --replace-fail "@OUT@" "$out"
-    chmod +x $out/lib/gopass/browsers-jsonapi-wrapper.sh
+    chmod +x $out/lib/gopass/browser-jsonapi-wrapper.sh
   '';
 
   postFixup = ''
