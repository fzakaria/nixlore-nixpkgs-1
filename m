From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gopass-jsonapi: add native messaging manifest
Date: Tue, 11 Feb 2025 10:26:38 +0000
Message-ID: <381123.patch.f2689f03e0bb@nixpkgs.nixlore.dev>
In-Reply-To: <381123@nixpkgs.nixlore.dev>
References: <381123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381123/commits/f2689f03e0bb949eaa93085547959d602705e5a4
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopass-jsonapi/package.nix | 42 ++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/pkgs/by-name/go/gopass-jsonapi/package.nix b/pkgs/by-name/go/gopass-jsonapi/package.nix
index 5a3ad29f431d..37588cb01ef8 100644
--- a/pkgs/by-name/go/gopass-jsonapi/package.nix
+++ b/pkgs/by-name/go/gopass-jsonapi/package.nix
@@ -5,6 +5,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  gnupg,
   gopass,
   apple-sdk_14,
 }:
@@ -44,6 +45,47 @@ buildGoModule rec {
   postFixup = ''
     wrapProgram $out/bin/gopass-jsonapi \
       --prefix PATH : "${gopass.wrapperPath}"
+
+    # Generate native messaging manifests for Chrome and Firefox.
+    # It would be nicer to not do that in the fixupPhase but `gopass-jsonapi configure`
+    # is run which relies on on the wrapped `gopass-jsonapi`.
+    export HOME=$(mktemp -d)
+    ${gnupg}/bin/gpg --batch --passphrase "" --quick-generate-key "user <user@localhost>"
+    ${gopass}/bin/gopass setup --name "user" --email "user@localhost"
+
+    # The options after `--print=false` are of no effect, but if missing
+    # `gopass-jsonapi configure` will ask for them. (`--global` is used to compute
+    # the manifest path, but it is overridden by `--manifest-path` and `--libpath`
+    # seems to only be used to compute Firefox' global manifest path, see
+    # https://github.com/gopasspw/gopass-jsonapi/blob/v1.15.14/setup_others.go#L33-L46)
+    #
+    # Manifest paths were taken from
+    # https://github.com/gopasspw/gopass-jsonapi/blob/v1.15.14/internal/jsonapi/manifest/manifest_path_linux.go
+    #
+    # Both calls will write `$out/lib/gopass_wrapper.sh` but they are identical.
+    # https://github.com/gopasspw/gopass-jsonapi/blob/v1.15.14/internal/jsonapi/manifest/wrapper.go#L14-L36
+    #
+    # `gopass-jsonapi configure` ask for confirmation before writing any files,
+    # `echo y` gives it.
+    echo y | "$out"/bin/gopass-jsonapi configure \
+      --browser chrome \
+      --path "$out"/lib \
+      --manifest-path "$out"/etc/chromium/native-messaging-hosts/com.justwatch.gopass.json \
+      --print=false \
+      --global \
+      --libpath "$out"/lib
+    echo y | "$out"/bin/gopass-jsonapi configure \
+      --browser firefox \
+      --path "$out"/lib \
+      --manifest-path "$out"/lib/mozilla/native-messaging-hosts/com.justwatch.gopass.json \
+      --print=false \
+      --global \
+      --libpath "$out"/lib
+    # Set $PATH for the wrapper script manually. gopass-jsonapi's own `$PATH`
+    # is already provided by `wrapProgram` above.
+    sed -e '/^export PATH=/d' -i "$out"/lib/gopass_wrapper.sh
+    wrapProgram "$out"/lib/gopass_wrapper.sh \
+      --prefix PATH : ${lib.makeBinPath [ "\"$out\"" gnupg ]}
   '';
 
   meta = {
