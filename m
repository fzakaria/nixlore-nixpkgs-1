From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-changes: init at v0.0.61
Date: Fri, 05 Apr 2024 17:53:34 +0000
Message-ID: <299859.c2040339544@nixpkgs.nixlore.dev>
In-Reply-To: <299859@nixpkgs.nixlore.dev>
References: <299859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299859#issuecomment-2040339544
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried disabling tests and keepDotFolder but ` wget https://github.com/pb33f/openapi-changes/archive/v0.0.60.tar.gz` returns
`the given path has multiple possibilities: #<Git::Ref:0x00007f00ad7c4fc0>, #<Git::Ref:0x00007f00ad7c2950>`.

I had to specify a revision and this worked:
```
diff --git a/pkgs/by-name/op/openapi-changes/package.nix b/pkgs/by-name/op/openapi-changes/package.nix
index 0fed1751ee55..4a9aa9c22290 100644
--- a/pkgs/by-name/op/openapi-changes/package.nix
+++ b/pkgs/by-name/op/openapi-changes/package.nix
@@ -12,19 +12,23 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "pb33f";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-THO1FNlnK3iRLJt0rlZBMLBom1FHVPBEQSgaKVGKWzA=";
+    rev = "62afb410701a9fbe25b51c58bff1d2c5e1286c0e";
+    hash = "sha256-c8Cu9DoUnm7jxUB2ekOq757NJTrlKUYhF6KHdFtPJRo=";
     # needed for tests
-    leaveDotGit = true;
+    # leaveDotGit = true;
   };
 
-  nativeCheckInputs = [ git makeWrapper ];
+  nativeBuildInputs = [makeWrapper ];
+  nativeCheckInputs = [ git ];
 
   postInstall = ''
     wrapProgram $out/bin/openapi-changes --prefix PATH : ${lib.makeBinPath [ git ]}
   '';
 
-  vendorHash = "sha256-gaBVwrSaIwe1eh8voq928cxM/d0urVUF0OUwWZb2fR8=";
+  vendorHash =
+  "sha256-gaBVwrSaIwe1eh8voq928cxM/d0urVUF0OUwWZb2fR8=";
+
+  doCheck = false;
 
   meta = with lib; {
     description = "The world's sexiest OpenAPI breaking changes detector";
```
