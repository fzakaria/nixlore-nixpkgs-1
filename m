From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: fix cross build
Date: Sun, 13 Apr 2025 03:02:09 +0000
Message-ID: <394601.c2799564785@nixpkgs.nixlore.dev>
In-Reply-To: <394601@nixpkgs.nixlore.dev>
References: <394601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394601#issuecomment-2799564785
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i seem to be getting bitwise identical results with a much simpler patch:
```diff
diff --git pkgs/development/compilers/openjdk/jre.nix pkgs/development/compilers/openjdk/jre.nix
index 00686803cb8f..e91ca6ab8090 100644
--- pkgs/development/compilers/openjdk/jre.nix
+++ pkgs/development/compilers/openjdk/jre.nix
@@ -11,6 +11,7 @@ let
     pname = "${jdk.pname}-minimal-jre";
     version = jdk.version;

+    nativeBuildInputs = [ jdk ];
     buildInputs = [ jdk ];

     dontUnpack = true;
```

is there some reason not to just add `jdk` to nativeBuildInputs like that?
