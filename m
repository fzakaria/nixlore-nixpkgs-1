From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tiny: use rustls
Date: Thu, 26 Dec 2024 03:17:29 +0000
Message-ID: <368241.patch.e25fe364faa4@nixpkgs.nixlore.dev>
In-Reply-To: <368241@nixpkgs.nixlore.dev>
References: <368241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368241/commits/e25fe364faa40a6010a62019200b9e09e086bd33
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/irc/tiny/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/tiny/default.nix b/pkgs/applications/networking/irc/tiny/default.nix
index 6a875fcceedd..5d1f6569447f 100644
--- a/pkgs/applications/networking/irc/tiny/default.nix
+++ b/pkgs/applications/networking/irc/tiny/default.nix
@@ -7,8 +7,8 @@
   Foundation,
   dbusSupport ? stdenv.hostPlatform.isLinux,
   dbus,
-  # rustls will be used for TLS if useOpenSSL=false
-  useOpenSSL ? stdenv.hostPlatform.isLinux,
+  # rustls will be used for TLS, enable this option to use OpenSSL instead
+  useOpenSSL ? false,
   openssl,
   notificationSupport ? stdenv.hostPlatform.isLinux,
 }:
