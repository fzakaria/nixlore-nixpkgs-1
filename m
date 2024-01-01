From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: drbd-utils
Date: Mon, 01 Jan 2024 23:02:57 +0000
Message-ID: <277921.c1873516075@nixpkgs.nixlore.dev>
In-Reply-To: <277921@nixpkgs.nixlore.dev>
References: <277921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277921#issuecomment-1873516075
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would build for me:

```patch
diff --git pkgs/os-specific/linux/drbd/default.nix pkgs/os-specific/linux/drbd/default.nix
index 0c5acd0ac064..783a852dd4f4 100644
--- pkgs/os-specific/linux/drbd/default.nix
+++ pkgs/os-specific/linux/drbd/default.nix
@@ -11,6 +11,7 @@
 , nixosTests
 , perl
 , systemd
+, keyutils

 # drbd-utils are compiled twice, once with forOCF = true to extract
 # its OCF definitions for use in the ocf-resource-agents derivation,
@@ -22,11 +23,11 @@

 stdenv.mkDerivation rec {
   pname = "drbd";
-  version = "9.19.1";
+  version = "9.27.0";

   src = fetchurl {
     url = "https://pkg.linbit.com/downloads/drbd/utils/${pname}-utils-${version}.tar.gz";
-    sha256 = "1l99kcrb0j85wxxmrdihpx9bk1a4sdi7wlp5m1x5l24k8ck1m5cf";
+    sha256 = "sha256-WJE9JPhFcUJsAC/6YBr2XH6mcGa9IGbYRh9p9bLMjeM=";
   };

   nativeBuildInputs = [
@@ -34,6 +35,7 @@ stdenv.mkDerivation rec {
     libxslt
     docbook_xsl
     asciidoctor
+    keyutils
   ];

   buildInputs = [
```

I am not sure renaming the package isn't going to break anyone's usecase. :shrug:
