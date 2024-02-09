From: "Dmitry Shachnev" <mitya57@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gevent: Cherry-pick fixes to events.py for Python < 3.10
Date: Fri, 09 Feb 2024 19:13:30 +0000
Message-ID: <287553.patch.fa754c5e19d5@nixpkgs.nixlore.dev>
In-Reply-To: <287553@nixpkgs.nixlore.dev>
References: <287553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287553/commits/fa754c5e19d56acc24a5960cde4ebf8b1877d881
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 61dac96af51b77aebb664e18daadd471dbec604f we backported upstream
patch to support Python 3.11, however that patch was not fully tested
and broke compatibility with Python 3.9. In particular, on line 126
of events.py entry_points is not defined.

There were two subsequent commits after that one which fix the issues
in Python < 3.10 branch. Each of them is one line when limited to
events.py, so I backported them too.

This fixes build of python39.pkgs.geventhttpclient in nixos-23.11
branch.
---
 pkgs/development/python-modules/gevent/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/gevent/default.nix b/pkgs/development/python-modules/gevent/default.nix
index a82e6472057c..2a82aa731754 100644
--- a/pkgs/development/python-modules/gevent/default.nix
+++ b/pkgs/development/python-modules/gevent/default.nix
@@ -42,6 +42,17 @@ buildPythonPackage rec {
       hash = "sha256-Y+cxIScuEgAVYmmxBJ8OI+JuJ4G+iiROTcRdWglo3l0=";
       includes = [ "src/gevent/events.py" ];
     })
+  ] ++ lib.optionals (pythonOlder "3.10") [
+    (fetchpatch {
+      url = "https://github.com/gevent/gevent/commit/07035b7e0ccf35abea20d774827423e959429df1.patch";
+      hash = "sha256-w4Lw9kFALkg4QDUXLvWVmlyiOYGKE0W7kJIMd1jpGHI=";
+      includes = [ "src/gevent/events.py" ];
+    })
+    (fetchpatch {
+      url = "https://github.com/gevent/gevent/commit/d9e2479b83da1a8b2e75720d9bfa771bb97d7c94.patch";
+      hash = "sha256-j6AtVCYpwPXBz8HUJHSD0VfvkBsKuZBrmHh9WRgoEl4=";
+      includes = [ "src/gevent/events.py" ];
+    })
   ];
 
   nativeBuildInputs = [
