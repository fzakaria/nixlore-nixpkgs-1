From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gatus: init at 5.7.0
Date: Wed, 01 Nov 2023 00:18:36 +0000
Message-ID: <264698.patch.10a6d8c3ba38@nixpkgs.nixlore.dev>
In-Reply-To: <264698@nixpkgs.nixlore.dev>
References: <264698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264698/commits/10a6d8c3ba38559a7595e32e98d546fa32a1030c
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/ga/gatus/package.nix | 46 +++++++++++++++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/ga/gatus/package.nix

diff --git a/pkgs/by-name/ga/gatus/package.nix b/pkgs/by-name/ga/gatus/package.nix
new file mode 100644
index 000000000000..83b62ad49b6e
--- /dev/null
+++ b/pkgs/by-name/ga/gatus/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "gatus";
+  version = "5.7.0";
+
+  src = fetchFromGitHub {
+    owner = "TwiN";
+    repo = "gatus";
+    rev = "v${version}";
+    hash = "sha256-GG5p2sAIameGo6IFt3IBwFuLfVFRbfHjrQrG6Ei9odA=";
+  };
+
+  vendorHash = "sha256-VYHBqVFXX7fUuW2UqPOlbRDEfcysYvjSlfm0UJ2mMGM=";
+
+  # Disable all tests that require network access in some form
+  checkFlags = let disabledTests = [
+    "TestCanCreateTCPConnection"
+    "TestCanPerformStartTLS"
+    "TestCanPerformTLS"
+    "TestChecker_IsConnected"
+    "TestConfig_RegisterHandlers"
+    "TestEndpoint/domain-expiration"
+    "TestEndpoint/endpoint-that-will-time-out-and-hidden-hostname"
+    "TestEndpoint/endpoint-that-will-time-out-and-hidden-url"
+    "TestGetDomainExpiration"
+    "TestIntegrationEvaluateHealth"
+    "TestIntegrationQuery"
+    "TestOIDCConfig_callbackHandler"
+    "TestPing"
+  ]; in [
+    "-skip=${builtins.concatStringsSep "|" disabledTests}"
+  ];
+
+  meta = {
+    description = "Automated developer-oriented status page";
+    homepage = "https://gatus.io";
+    changelog = "https://github.com/TwiN/gatus/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ christoph-heiss ];
+    platforms = lib.platforms.linux;
+  };
+}
