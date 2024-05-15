From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-allauth: 0.61.1 -> 0.63.0
Date: Wed, 15 May 2024 13:24:55 +0000
Message-ID: <306556.c2112520875@nixpkgs.nixlore.dev>
In-Reply-To: <306556@nixpkgs.nixlore.dev>
References: <306556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306556#issuecomment-2112520875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please update to 0.63.0 and also adopt the split dependencies in 0.62.0

```diff
diff --git a/pkgs/development/python-modules/django-allauth/default.nix b/pkgs/development/python-modules/django-allauth/default.nix
index 8a1f6dc8ac06..3d7103e6af47 100644
--- a/pkgs/development/python-modules/django-allauth/default.nix
+++ b/pkgs/development/python-modules/django-allauth/default.nix
@@ -46,18 +46,25 @@

   propagatedBuildInputs = [
     django
-    pyjwt
-    python3-openid
-    requests
-    requests-oauthlib
-  ] ++ pyjwt.optional-dependencies.crypto;
+  ];

   passthru.optional-dependencies = {
+    mfa = [
+      qrcode
+    ];
+    openid = [
+      python3-openid
+    ];
     saml = [
       python3-saml
     ];
-    mfa = [
-      qrcode
+    socialaccount = [
+      pyjwt
+      requests
+      requests-oauthlib
+    ] ++ pyjwt.optional-dependencies.crypto;
+    steam = [
+      python3-openid
     ];
   };
```
