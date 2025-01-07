From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wavelog: init at 1.9.1
Date: Tue, 07 Jan 2025 02:47:04 +0000
Message-ID: <371658.patch.8d5473978aaf@nixpkgs.nixlore.dev>
In-Reply-To: <371658@nixpkgs.nixlore.dev>
References: <371658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371658/commits/8d5473978aaf5d745731e9b3280d1a2ec693089c
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Init wavelog, an amateur radio logging application.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/wa/wavelog/package.nix | 37 +++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/wa/wavelog/package.nix

diff --git a/pkgs/by-name/wa/wavelog/package.nix b/pkgs/by-name/wa/wavelog/package.nix
new file mode 100644
index 000000000000..5154df57d54b
--- /dev/null
+++ b/pkgs/by-name/wa/wavelog/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+  php,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "wavelog";
+  version = "1.9.1";
+
+  src = fetchFromGitHub {
+    owner = "wavelog";
+    repo = pname;
+    tag = version;
+    hash = "sha256-BYCRqb27QWOo74w3O6tfZGEDF3UInsgshsIm9uxOm+8=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    cp -R . $out
+    runHook postInstall
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Webbased Amateur Radio Logging Software";
+    license = lib.licenses.mit;
+    homepage = "https://www.wavelog.org";
+    platforms = php.meta.platforms;
+    maintainers = with lib.maintainers; [ ethancedwards8 ];
+  };
+}
