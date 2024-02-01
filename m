From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unifi: fix https firewall exception
Date: Thu, 01 Feb 2024 20:34:52 +0000
Message-ID: <285628.patch.cd47328b0b40@nixpkgs.nixlore.dev>
In-Reply-To: <285628@nixpkgs.nixlore.dev>
References: <285628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285628/commits/cd47328b0b403870933e6e1cdcd9113e0512d983
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current firewall exception for port 8843 seems to be a typo.
If the user does not manually expose port 8443 the setup process of
the Unifi controller fails because it tries to redirect to the https
port which is not properly exposed, leaving the user with a blank page.
---
 nixos/modules/services/networking/unifi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index 8eb29f2bcdb6..87242cda8f4b 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -105,7 +105,7 @@ in
       allowedTCPPorts = [
         8080  # Port for UAP to inform controller.
         8880  # Port for HTTP portal redirect, if guest portal is enabled.
-        8843  # Port for HTTPS portal redirect, ditto.
+        8443  # Port for HTTPS portal redirect, ditto.
         6789  # Port for UniFi mobile speed test.
       ];
       allowedUDPPorts = [
