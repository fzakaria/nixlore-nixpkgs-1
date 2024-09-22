From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-7_0: init at 7.0.14
Date: Sun, 22 Sep 2024 23:58:00 +0000
Message-ID: <335665.c2367025192@nixpkgs.nixlore.dev>
In-Reply-To: <335665@nixpkgs.nixlore.dev>
References: <335665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335665#issuecomment-2367025192
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the SCons issue with an unrelated package while doing a large rebuild. The following patch should fix it:

```patch
diff --git a/SCons/Platform/darwin.py b/SCons/Platform/darwin.py
index 381b54249..4ab7466c6 100644
--- a/SCons/Platform/darwin.py
+++ b/SCons/Platform/darwin.py
@@ -46,7 +46,7 @@ def generate(env) -> None:
     # make sure this works on Macs with Tiger or earlier
     try:
         dirlist = os.listdir('/etc/paths.d')
-    except FileNotFoundError:
+    except (FileNotFoundError, PermissionError):
         dirlist = []
 
     for file in dirlist:

```
