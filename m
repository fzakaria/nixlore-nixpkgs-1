From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.google-auth: 2.21.0 -> 2.27.0
Date: Tue, 13 Feb 2024 14:52:45 +0000
Message-ID: <288101.r1878167297@nixpkgs.nixlore.dev>
In-Reply-To: <288101@nixpkgs.nixlore.dev>
References: <288101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288101#pullrequestreview-1878167297
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good to me, but seems the package was broken already. We need to move click to propagated build inputs.

We would need this change.
```patch
diff --git a/pkgs/development/python-modules/google-auth-oauthlib/default.nix b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
index abc6fef98d09..b774427452aa 100644
--- a/pkgs/development/python-modules/google-auth-oauthlib/default.nix
+++ b/pkgs/development/python-modules/google-auth-oauthlib/default.nix
@@ -28,12 +28,12 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    click
     google-auth
     requests-oauthlib
   ];
 
   nativeCheckInputs = [
-    click
     mock
     pytestCheckHook
   ];
```

I tried to create an install check, but it didn't catch this, since the install check will have the check inputs...
