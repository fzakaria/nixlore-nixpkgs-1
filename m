From: "Anton Dyudin" <ohAitch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: fix numpy example test value
Date: Mon, 11 Mar 2024 03:30:45 +0000
Message-ID: <294902.patch.5c76e14dca98@nixpkgs.nixlore.dev>
In-Reply-To: <294902@nixpkgs.nixlore.dev>
References: <294902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294902/commits/5c76e14dca98addda041e47821f4f92ef97a87cf
X-GitHub-Login: ohAitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making the test test the right thing made it fail

see PR discussion
---
 nixos/doc/manual/development/writing-nixos-tests.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 48973fcc0e1e..50886376c240 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -261,7 +261,7 @@ added using the parameter `extraPythonPackages`. For example, you could add
 
   testScript = ''
     import numpy as np
-    assert str(np.zeros(4)) == "array([0., 0., 0., 0.])"
+    assert str(np.zeros(4)) == "[0. 0. 0. 0.]"
   '';
 }
 ```
