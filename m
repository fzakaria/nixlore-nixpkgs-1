From: "moy" <moy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-multiple-choice: add missing runtime dependencies
Date: Sat, 03 Jan 2026 21:43:05 +0000
Message-ID: <380878.c3707386391@nixpkgs.nixlore.dev>
In-Reply-To: <380878@nixpkgs.nixlore.dev>
References: <380878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380878#issuecomment-3707386391
X-GitHub-Login: moy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, sorry I messed up my testing: to get the printing dialog I actually need to add NetCUPS to `buildInputs` (in the `++ (with perlPackages; [` part) too, i.e.:

```
--- a//package.nix
+++ b//package.nix
@@ -135,6 +135,7 @@ stdenv.mkDerivation (finalAttrs: rec {
       GlibObjectIntrospection
       Gtk3
       LocaleGettext
+      NetCUPS
       PerlMagick
       TextCSV
       XMLParser
```
