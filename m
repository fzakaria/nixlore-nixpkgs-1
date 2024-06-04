From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cgit: handle list setting type
Date: Tue, 04 Jun 2024 20:45:33 +0000
Message-ID: <317293.c2148387466@nixpkgs.nixlore.dev>
In-Reply-To: <317293@nixpkgs.nixlore.dev>
References: <317293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317293#issuecomment-2148387466
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, this allows writing:

```patch
   services.cgit."cgit.example.org" = {
-    extraConfig = ''
-      readme=main:README.md
-      readme=main:readme.md
-      readme=master:README.md
-      readme=master:readme.md
-    '';
+    settings = {
+      readme = [
+        "main:README.md"
+        "main:readme.md"
+        "master:README.md"
+        "master:readme.md"
+      ];
+    };
   };
```
