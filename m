From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-cli: override msal with 1.32.3
Date: Thu, 15 May 2025 08:12:51 +0000
Message-ID: <407286.patch.9bd5a772bc6c@nixpkgs.nixlore.dev>
In-Reply-To: <407286@nixpkgs.nixlore.dev>
References: <407286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407286/commits/9bd5a772bc6c0ac679640929e37a5531c0853a8c
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/az/azure-cli/python-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/az/azure-cli/python-packages.nix b/pkgs/by-name/az/azure-cli/python-packages.nix
index 1d960579b16e..d619b8e0fbd8 100644
--- a/pkgs/by-name/az/azure-cli/python-packages.nix
+++ b/pkgs/by-name/az/azure-cli/python-packages.nix
@@ -208,6 +208,14 @@ let
       azure-mgmt-synapse =
         overrideAzureMgmtPackage super.azure-mgmt-synapse "2.1.0b5" "zip"
           "sha256-5E6Yf1GgNyNVjd+SeFDbhDxnOA6fOAG6oojxtCP4m+k=";
+
+      # Observed error during runtime:
+      # AttributeError: Can't get attribute 'NormalizedResponse' on <module 'msal.throttled_http_client' from
+      # '/nix/store/xxx-python3.12-msal-1.32.0/lib/python3.12/site-packages/msal/throttled_http_client.py'>.
+      # Did you mean: '_msal_public_app_kwargs'?
+      msal =
+        overrideAzureMgmtPackage super.msal "1.32.3" "tar.gz"
+          "sha256-XuoDhonHilpwyo7L4SRUWLVahXvQlu+2mJxpuhWYXTU=";
     };
   };
 in
