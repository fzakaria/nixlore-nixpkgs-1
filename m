From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] theharvester: add ujson dependency
Date: Sat, 10 Feb 2024 00:30:53 +0000
Message-ID: <287622.patch.890d388ca76a@nixpkgs.nixlore.dev>
In-Reply-To: <287622@nixpkgs.nixlore.dev>
References: <287622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287622/commits/890d388ca76ac845e36ed9f322dffa692bb301ce
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TheHarvester needs a runtime dependency `python3Packages.ujson` to be run and to prevent the error:
```
Traceback (most recent call last):
  File "/nix/store/5bp2i3hw2yps73jmdf0h8yrngp7j5b8j-theharvester-4.4.4/bin/.theHarvester-wrapped", line 7, in <module>
    from theHarvester import __main__
  File "/nix/store/5bp2i3hw2yps73jmdf0h8yrngp7j5b8j-theharvester-4.4.4/lib/python3.11/site-packages/theHarvester/__main__.py", line 13, in <module>
    import ujson
ModuleNotFoundError: No module named 'ujson'
```
---
 pkgs/tools/security/theharvester/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/theharvester/default.nix b/pkgs/tools/security/theharvester/default.nix
index ad5152e7e1fe..107bc40f89fb 100644
--- a/pkgs/tools/security/theharvester/default.nix
+++ b/pkgs/tools/security/theharvester/default.nix
@@ -47,6 +47,7 @@ python3.pkgs.buildPythonApplication rec {
     shodan
     slowapi
     starlette
+    ujson
     uvicorn
     uvloop
   ];
