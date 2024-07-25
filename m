From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.labgrid: disable flaky test
Date: Thu, 25 Jul 2024 21:15:34 +0000
Message-ID: <330007.patch.c5165cc4276e@nixpkgs.nixlore.dev>
In-Reply-To: <330007@nixpkgs.nixlore.dev>
References: <330007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330007/commits/c5165cc4276e3eea950fcacf9c24a631c0b0fba2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes:

```
_________________________________ test_timing __________________________________

    def test_timing():
        step = step_sleep()
>       assert step.duration == pytest.approx(0.25, abs=1e-2)
E       assert 0.2613552769180387 == 0.25 ± 1.0e-02
E
E         comparison failed
E         Obtained: 0.2613552769180387
E         Expected: 0.25 ± 1.0e-02

tests/test_step.py:36: AssertionError
```
---
 pkgs/development/python-modules/labgrid/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/labgrid/default.nix b/pkgs/development/python-modules/labgrid/default.nix
index 405bbfa33810..b283a72b09ed 100644
--- a/pkgs/development/python-modules/labgrid/default.nix
+++ b/pkgs/development/python-modules/labgrid/default.nix
@@ -82,6 +82,11 @@ buildPythonPackage rec {
     pytest-dependency
   ];
 
+  disabledtests = [
+    # flaky, timing sensitive
+    "test_timing"
+  ];
+
   meta = with lib; {
     description = "Embedded control & testing library";
     homepage = "https://labgrid.org";
