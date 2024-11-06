From: "Antares0982" <Antares0982@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: setuptools for python39
Date: Wed, 06 Nov 2024 17:03:21 +0000
Message-ID: <353830.c2460322845@nixpkgs.nixlore.dev>
In-Reply-To: <353830@nixpkgs.nixlore.dev>
References: <353830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353830#issuecomment-2460322845
X-GitHub-Login: Antares0982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems a simple patch like this should work:
```
diff --git a/setuptools/_vendor/importlib_metadata/__init__.py b/setuptools/_vendor/importlib_metadata/__init__.py
index ed4813551..790513de1 100644
--- a/setuptools/_vendor/importlib_metadata/__init__.py
+++ b/setuptools/_vendor/importlib_metadata/__init__.py
@@ -836,7 +836,7 @@ class Prepared:
         """
         PEP 503 normalization plus dashes as underscores.
         """
-        return re.sub(r"[-_.]+", "-", name).lower().replace('-', '_')
+        return re.sub(r"[-_.]+", "-", str(name)).lower().replace('-', '_')
 
     @staticmethod
     def legacy_normalize(name):
```

But the reason why the recent nixos-unstable breaks setuptools is still unknown.
