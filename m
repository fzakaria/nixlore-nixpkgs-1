From: "wh0" <wh0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elixir: use env shebang only on Darwin
Date: Thu, 09 Jan 2025 06:01:33 +0000
Message-ID: <372297.patch.55442f689a92@nixpkgs.nixlore.dev>
In-Reply-To: <372297@nixpkgs.nixlore.dev>
References: <372297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372297/commits/55442f689a925f1a4d2efb4d4990d98cc9faca98
X-GitHub-Login: wh0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/elixir/generic-builder.nix          | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
index b3a7f60e0308..1abbdd25c989 100644
--- a/pkgs/development/interpreters/elixir/generic-builder.nix
+++ b/pkgs/development/interpreters/elixir/generic-builder.nix
@@ -57,6 +57,16 @@ let
       true
     else
       versionOlder (versions.major (getVersion erlang)) maxShiftMajor;
+
+  elixirShebang =
+    if stdenv.hostPlatform.isDarwin then
+      # Darwin disallows shebang scripts from using other scripts as their
+      # command. Use env as an intermediary instead of calling elixir directly
+      # (another shebang script).
+      # See https://github.com/NixOS/nixpkgs/pull/9671
+      "${coreutils}/bin/env $out/bin/elixir"
+    else
+      "$out/bin/elixir";
 in
 assert assertMsg (versionAtLeast (getVersion erlang) minimumOTPVersion) compatibilityMsg;
 assert assertMsg maxAssert compatibilityMsg;
@@ -104,7 +114,7 @@ stdenv.mkDerivation ({
     done
 
     substituteInPlace $out/bin/mix \
-      --replace "/usr/bin/env elixir" "${coreutils}/bin/env $out/bin/elixir"
+      --replace "/usr/bin/env elixir" "${elixirShebang}"
   '';
 
   pos = builtins.unsafeGetAttrPos "sha256" args;
