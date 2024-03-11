From: "Anton Dyudin" <ohAitch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix test in writing-nixos-tests.section.md
Date: Mon, 11 Mar 2024 03:30:44 +0000
Message-ID: <294902.patch.024bd6263468@nixpkgs.nixlore.dev>
In-Reply-To: <294902@nixpkgs.nixlore.dev>
References: <294902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294902/commits/024bd6263468bc46084cb173f5c8935fb78bde85
X-GitHub-Login: ohAitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That paren couldn't possibly have been in the right place.

(I do not have nix set up to generate `writing-nixos-tests.section.xml` or verify the test or anything, please do whatever is appropriate with this trivial change)
---
 nixos/doc/manual/development/writing-nixos-tests.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 84b247fd2042..48973fcc0e1e 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -261,7 +261,7 @@ added using the parameter `extraPythonPackages`. For example, you could add
 
   testScript = ''
     import numpy as np
-    assert str(np.zeros(4) == "array([0., 0., 0., 0.])")
+    assert str(np.zeros(4)) == "array([0., 0., 0., 0.])"
   '';
 }
 ```
