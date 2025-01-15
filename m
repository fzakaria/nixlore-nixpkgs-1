From: "nyawox" <git@dof.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bitwarden-desktop: add firefox native messaging host json
Date: Wed, 15 Jan 2025 13:56:50 +0000
Message-ID: <374068.patch.f7bae0c98eef@nixpkgs.nixlore.dev>
In-Reply-To: <374068@nixpkgs.nixlore.dev>
References: <374068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374068/commits/f7bae0c98eefa6cfedfe1f32d0439aaacecd2246
X-GitHub-Login: nyawox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bitwarden-desktop/firefox-native-messaging-host.json   | 7 +++++++
 pkgs/by-name/bi/bitwarden-desktop/package.nix              | 3 +++
 2 files changed, 10 insertions(+)
 create mode 100644 pkgs/by-name/bi/bitwarden-desktop/firefox-native-messaging-host.json

diff --git a/pkgs/by-name/bi/bitwarden-desktop/firefox-native-messaging-host.json b/pkgs/by-name/bi/bitwarden-desktop/firefox-native-messaging-host.json
new file mode 100644
index 000000000000..e9f5f9931906
--- /dev/null
+++ b/pkgs/by-name/bi/bitwarden-desktop/firefox-native-messaging-host.json
@@ -0,0 +1,7 @@
+{
+  "name": "com.8bit.bitwarden",
+  "description": "Bitwarden desktop <-> browser bridge",
+  "path": "@out@/bin/desktop_proxy",
+  "type": "stdio",
+  "allowed_extensions": ["{446900e4-71c2-419f-a6a7-df9c091e268b}"]
+}
diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 20ffb795e636..0215496b81a6 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -161,6 +161,9 @@ buildNpmPackage rec {
     mkdir -p $out/bin
     cp -r apps/desktop/desktop_native/target/release/desktop_proxy $out/bin
 
+    mkdir -p $out/lib/mozilla/native-messaging-hosts
+    substituteAll ${./firefox-native-messaging-host.json} $out/lib/mozilla/native-messaging-hosts/com.8bit.bitwarden.json
+
     pushd apps/desktop/dist/linux-${lib.optionalString stdenv.hostPlatform.isAarch64 "arm64-"}unpacked
     mkdir -p $out/opt/Bitwarden
     cp -r locales resources{,.pak} $out/opt/Bitwarden
