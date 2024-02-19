From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goldwarden: 0.2.10 -> 0.2.12, install Firefox extension manifest
Date: Mon, 19 Feb 2024 17:47:27 +0000
Message-ID: <289997.patch.48181cfa21b8@nixpkgs.nixlore.dev>
In-Reply-To: <289997@nixpkgs.nixlore.dev>
References: <289997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289997/commits/48181cfa21b8513bd5ce13e28a0884bd72202211
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goldwarden/manifest.json | 9 +++++++++
 pkgs/by-name/go/goldwarden/package.nix   | 9 ++++++---
 2 files changed, 15 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/go/goldwarden/manifest.json

diff --git a/pkgs/by-name/go/goldwarden/manifest.json b/pkgs/by-name/go/goldwarden/manifest.json
new file mode 100644
index 000000000000..294514e719ab
--- /dev/null
+++ b/pkgs/by-name/go/goldwarden/manifest.json
@@ -0,0 +1,9 @@
+{
+  "name": "com.8bit.bitwarden",
+  "description": "Bitwarden desktop <-> browser bridge",
+  "path": "@out@/bin/goldwarden",
+  "type": "stdio",
+  "allowed_extensions": [
+    "{446900e4-71c2-419f-a6a7-df9c091e268b}"
+  ]
+}
diff --git a/pkgs/by-name/go/goldwarden/package.nix b/pkgs/by-name/go/goldwarden/package.nix
index edb7f892efd9..e3cea05d227d 100644
--- a/pkgs/by-name/go/goldwarden/package.nix
+++ b/pkgs/by-name/go/goldwarden/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule rec {
   pname = "goldwarden";
-  version = "0.2.10";
+  version = "0.2.12";
 
   src = fetchFromGitHub {
     owner = "quexten";
     repo = "goldwarden";
     rev = "v${version}";
-    hash = "sha256-NYK9H9BCjUweip8HjxHqN2wjUGmg0zicJSC/S1hpvx8=";
+    hash = "sha256-W6dqxHGZGHuVOUNYWMpfswzG2bSCRyY58ya/ZqAMxyY=";
   };
 
-  vendorHash = "sha256-AiYgI2dBhVYxGNU7t4dywi8KWiffO6V05KFYoGzA0t4=";
+  vendorHash = "sha256-IH0p7t1qInA9rNYv6ekxDN/BT5Kguhh4cZfmL+iqwVU=";
 
   ldflags = [ "-s" "-w" ];
 
@@ -32,6 +32,9 @@ buildGoModule rec {
       --suffix PATH : ${lib.makeBinPath [dbus pinentry]}
 
     install -Dm644 $src/resources/com.quexten.goldwarden.policy -t $out/share/polkit-1/actions
+
+    mkdir -p $out/lib/mozilla/native-messaging-hosts
+    substituteAll ${./manifest.json} $out/lib/mozilla/native-messaging-hosts/com.8bit.bitwarden.json
   '';
 
   passthru.updateScript = nix-update-script {};
