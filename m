From: "Percy Ma" <kecrily@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] telegram-mac-bin: init at 13.2.0.283494
Date: Thu, 01 May 2025 08:30:35 +0000
Message-ID: <403243.patch.ec3a68d3b8ff@nixpkgs.nixlore.dev>
In-Reply-To: <403243@nixpkgs.nixlore.dev>
References: <403243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403243/commits/ec3a68d3b8ff4ab472d869b6c9a410198d48c3f3
X-GitHub-Login: kecrily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |  7 +++
 pkgs/by-name/te/telegram-mac-bin/package.nix | 54 ++++++++++++++++++++
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/te/telegram-mac-bin/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e3af96a1cffa..0fe3308d976b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15037,6 +15037,13 @@
     githubId = 37185887;
     name = "Calvin Kim";
   };
+  kecrily = {
+    name = "Percy Ma";
+    email = "kecrily@gmail.com";
+    github = "kecrily";
+    githubId = 45708948;
+    keys = [ { fingerprint = "6492 E006 8606 4BD8 561B  ADBD A254 7DFF 0237 D6EC"; } ];
+  };
   kedry = {
     name = "Kevin Edry";
     github = "kedry";
diff --git a/pkgs/by-name/te/telegram-mac-bin/package.nix b/pkgs/by-name/te/telegram-mac-bin/package.nix
new file mode 100644
index 000000000000..23c781f783e1
--- /dev/null
+++ b/pkgs/by-name/te/telegram-mac-bin/package.nix
@@ -0,0 +1,54 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchzip,
+  writeScript,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "telegram-mac-bin";
+  version = "13.2.0.283494";
+  src = fetchzip {
+    url = "https://osx.telegram.org/updates/Telegram-${finalAttrs.version}.app.zip";
+    sha256 = "fkKpEcpQkufr2k0xDm354ii21mXYf7GeXDe0vCeAIYI=";
+  };
+
+  dontBuild = true;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = with finalAttrs.meta; ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/${mainProgram}.app
+    cp -r Contents $out/Applications/${mainProgram}.app/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = writeScript "update-telegram-mac" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl common-updater-scripts libxml2
+
+    xml_data=$(curl -s https://osx.telegram.org/updates/versions.xml)
+
+    version=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@*[local-name()='version'])" -)
+    short_version=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@*[local-name()='shortVersionString'])" -)
+    url=$(echo "$xml_data" | xmllint --xpath "string(//channel/item[1]/enclosure/@url)" -)
+
+    new_version="$short_version.$version"
+    sha256=$(nix-prefetch-url --unpack --name source $url)
+    new_sha=$(nix hash convert --to base64 sha256:$sha256)
+
+    update-source-version ${finalAttrs.pname} $new_version $new_sha
+  '';
+
+  meta = {
+    description = "Telegram for macOS";
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.darwin;
+    homepage = "https://mac.telegram.org/";
+    maintainers = with lib.maintainers; [ kecrily ];
+    mainProgram = "Telegram";
+  };
+})
