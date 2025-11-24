From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wallrizz: init at 1.4.0
Date: Mon, 24 Nov 2025 19:28:52 +0000
Message-ID: <418368.r3501924591@nixpkgs.nixlore.dev>
In-Reply-To: <418368@nixpkgs.nixlore.dev>
References: <418368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418368#pullrequestreview-3501924591
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this PR a try and I think it's almost good, here's the diff of what I would change:

```diff
diff --git a/pkgs/by-name/wa/wallrizz/package.nix b/pkgs/by-name/wa/wallrizz/package.nix
index 9ca48259f9..0afbf30ae5 100644
--- a/pkgs/by-name/wa/wallrizz/package.nix
+++ b/pkgs/by-name/wa/wallrizz/package.nix
@@ -32,7 +32,7 @@
     hash = "sha256-v3dulDrbvAvwgeDlDt7um2qmZOkBkd5alaq8hyfgGfQ=";
   };
 
-  buildInputs = [
+  nativeBuildInputs = [
     quickjs
   ];
 
@@ -44,7 +44,6 @@
 
     cd src
     qjsc -flto -D extensionHandlerWorker.js -o WallRizz main.js
-    cp WallRizz ../
 
     runHook postBuild
   '';
```
