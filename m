From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cp-p: init
Date: Thu, 23 Nov 2023 08:46:38 +0000
Message-ID: <269005.c1824003268@nixpkgs.nixlore.dev>
In-Reply-To: <269005@nixpkgs.nixlore.dev>
References: <269005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269005#issuecomment-1824003268
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I use SRI Hash and fix whitespace issues?

You can convert your hashes into SRI format using the [`nix hash`](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-hash) command line utility:
```console
$ nix hash to-sri sha256:1ki8bp33d9xf4jinr0isvkxq3i86xi1kkv2f5x54as6i0yz9w7iq
sha256-OB6evgfRaEVKL07sOUPsBsWB+9w6gmyjJK6nNsZdKM4=
```

Your text editor should have some builtin way to fix whitespace. In, e.g., Emacs it's just `M-x delete-trailing-whitespace`.

```diff
--- package.nix
+++ package.nix
@@ -10,10 +10,10 @@
     owner = "Naheel-Azawy";
     repo = "cp-p";
     rev = "2e97ba534a5892c47a0317a038b19bcda221e5e6";
-    sha256 = "1ki8bp33d9xf4jinr0isvkxq3i86xi1kkv2f5x54as6i0yz9w7iq";
+    hash = "sha256-OB6evgfRaEVKL07sOUPsBsWB+9w6gmyjJK6nNsZdKM4=";
   };
-  
-  makeFlags = [ "PREFIX=$(out)" "BINPREFIX=$(PREFIX)/bin" ]; 
+
+  makeFlags = [ "PREFIX=$(out)" "BINPREFIX=$(PREFIX)/bin" ];
 
   meta = {
     homepage = "https://github.com/Naheel-Azawy/cp-p";
@@ -21,5 +21,5 @@
     license = with lib.licenses; [ gpl3Only ];
     maintainers = with lib.maintainers; [ deadendpl ];
     platforms = lib.platforms.all;
-  }; 
+  };
 }
```
