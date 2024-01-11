From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flare-signal: 0.11.1 -> 0.11.2
Date: Thu, 11 Jan 2024 23:09:34 +0000
Message-ID: <279693.c1888111897@nixpkgs.nixlore.dev>
In-Reply-To: <279693@nixpkgs.nixlore.dev>
References: <279693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279693#issuecomment-1888111897
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should do it, but I can't replicate the problem on my system as is (presumably because I'm running gnome?)

```
diff --git a/pkgs/applications/networking/instant-messengers/flare-signal/default.nix b/pkgs/applications/networking/instant-messengers/flare-signal/default.nix
index b33cdbfc4acd..d330d031b310 100644
--- a/pkgs/applications/networking/instant-messengers/flare-signal/default.nix
+++ b/pkgs/applications/networking/instant-messengers/flare-signal/default.nix
@@ -10,6 +10,7 @@
 , libspelling
 , libsecret
 , libadwaita
+, gtk4
 , gtksourceview5
 , rustPlatform
 , rustc
@@ -55,6 +56,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    gtk4
     gtksourceview5
     libadwaita
     libsecret
```
