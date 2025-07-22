From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authentik,authentik.outposts.{ldap,radius,proxy}: 2025.4.1 -> 2024.6.4
Date: Tue, 22 Jul 2025 17:08:53 +0000
Message-ID: <424713.c3103917969@nixpkgs.nixlore.dev>
In-Reply-To: <424713@nixpkgs.nixlore.dev>
References: <424713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424713#issuecomment-3103917969
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The psycopg package builds just fine on aarch64-linux, if not we'd be in deep shit.

https://github.com/user-attachments/assets/7da43610-4b54-4cd0-979d-a921be6973ad

The following is all that's required for authentik to build on aarch64-linux. Why the outputs differ I have not looked into yet.
```patch
diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
index 7866c37da46f..98274fe8a32e 100644
--- a/pkgs/by-name/au/authentik/package.nix
+++ b/pkgs/by-name/au/authentik/package.nix
@@ -43,7 +43,11 @@ let
 
     sourceRoot = "${src.name}/website";
 
-    outputHash = "sha256-1qlJf4mVYM5znF3Ifi7CpGMfinUsb/YoXGeM6QLYMis=";
+    outputHash = {
+      "aarch64-linux" = "sha256-+UObt/FhHkEzZUR24ND6phSDqvuzaOuUiyoW0dolsiY=";
+      "x86_64-linux" = "sha256-1qlJf4mVYM5znF3Ifi7CpGMfinUsb/YoXGeM6QLYMis=";
+    }.${stdenvNoCC.hostPlatform.system} or (throw "authentik-website-deps: unsupported hust platform");
+
     outputHashMode = "recursive";
 
     nativeBuildInputs = [
@@ -130,7 +134,10 @@ let
 
     sourceRoot = "${src.name}/web";
 
-    outputHash = "sha256-m0vYUevOz6pof8XqiZHXzgPhkQLUUFOdblmfOjHJUJc=";
+    outputHash = {
+      "aarch64-linux" = "sha256-e4v7f3+/e++CI9xa9G2/47y8Dga+vluyUtBXGyaWFcI=";
+      "x86_64-linux" = "sha256-m0vYUevOz6pof8XqiZHXzgPhkQLUUFOdblmfOjHJUJc=";
+    }.${stdenvNoCC.hostPlatform.system} or (throw "authentik-webui-deps: unsupported hust platform");
     outputHashMode = "recursive";
 
     nativeBuildInputs = [
```
