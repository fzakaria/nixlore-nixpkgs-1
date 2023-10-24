From: "SeineEloquenz" <SeineEloquenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] celeste: 0.7.0 -> 0.8.0
Date: Tue, 24 Oct 2023 21:22:38 +0000
Message-ID: <263177.c1778061370@nixpkgs.nixlore.dev>
In-Reply-To: <263177@nixpkgs.nixlore.dev>
References: <263177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263177#issuecomment-1778061370
X-GitHub-Login: SeineEloquenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [this commit](https://github.com/hwittenborn/celeste/commit/ca44833486dda61e1f26887d75ef6740f768faef) the celeste dev stated that gtk3 and libappindicator are no longer needed. This commit has already been merged to nixpkgs in v0.7.0, maybe we can therefore drop the dependency from the derivation as well?

EDIT:
I was able to successfully build celeste without gtk3 and libappindicator-gtk3 with the following changes to the derivation:
```diff
@@ -10,10 +10,9 @@
 , gdk-pixbuf
 , glib
 , graphene
-, gtk3
+, dbus
 , gtk4
 , libadwaita
-, libappindicator-gtk3
 , librclone
 , pango
 , rclone
@@ -67,7 +66,7 @@ rustPlatform.buildRustPackage rec {
     gdk-pixbuf
     glib
     graphene
-    gtk3
+    dbus
     gtk4
     libadwaita
     librclone
@@ -76,7 +75,6 @@ rustPlatform.buildRustPackage rec {
 
   preFixup = ''
     gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libappindicator-gtk3 ]}"
       --prefix PATH : "${lib.makeBinPath [ rclone ]}"
     )
   '';
```
