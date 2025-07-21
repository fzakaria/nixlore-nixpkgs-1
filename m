From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.7 -> 0.1.9
Date: Mon, 21 Jul 2025 13:11:07 +0000
Message-ID: <421992.c3096737997@nixpkgs.nixlore.dev>
In-Reply-To: <421992@nixpkgs.nixlore.dev>
References: <421992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421992#issuecomment-3096737997
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream `package-lock.json` is missing the `resolved` and `integrity` fields for certain dependencies since version 0.1.7, leading to the build failure. I have submitted a pull request upstream to address this issue ([google-gemini/gemini-cli#3501](https://github.com/google-gemini/gemini-cli/pull/3501)). In the interim, the attached patch should provide a workaround for the version 0.1.9. [0001-build-deps-Add-missing-resolved-and-integrity-for-al.patch](https://github.com/user-attachments/files/21118249/0001-build-deps-Add-missing-resolved-and-integrity-for-al.patch)

@ljxfstorm  This was merged, so it should be in the next release 0.1.14.

I built the package with the current [`HEAD`](https://github.com/google-gemini/gemini-cli/commit/45b764943ae9dd2d5f18ece0aaa13f84eaa4ad5c), but it still doesn't build unfortunately.

Attached is the build log.

[jdlyr1n8z31s9m44iv5liqjiynzdsdp1-gemini-cli-0.1.14-pre.drv.txt](https://github.com/user-attachments/files/21347557/jdlyr1n8z31s9m44iv5liqjiynzdsdp1-gemini-cli-0.1.14-pre.drv.txt)


Here is the package diff:

```patch
diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 962596d20570..6ccbc8a8a5d2 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -15,18 +15,18 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "gemini-cli";
-  version = "0.1.7";
+  version = "0.1.14-pre";
 
   src = fetchFromGitHub {
     owner = "google-gemini";
     repo = "gemini-cli";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-DAenod/w9BydYdYsOnuLj7kCQRcTnZ81tf4MhLUug6c=";
+    rev = "45b764943ae9dd2d5f18ece0aaa13f84eaa4ad5c";
+    hash = "sha256-ZLG028PkD9QuWWLjubcTJRTUyNmF7THtVRcQePSBfqY=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-otogkSsKJ5j1BY00y4SRhL9pm7CK9nmzVisvGCDIMlU=";
+    hash = "sha256-Zm3PtIiLNEHqP09YR9+OBp2NdrtU8FxIteEh46zTVuE=";
   };
 
   preConfigure = ''

```
