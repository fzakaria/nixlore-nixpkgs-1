From: "Jos van Bakel" <jos@codeaddict.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonic-pi: pin ruby version
Date: Mon, 05 May 2025 12:11:13 +0000
Message-ID: <404352.patch.dd8ccba78577@nixpkgs.nixlore.dev>
In-Reply-To: <404352@nixpkgs.nixlore.dev>
References: <404352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404352/commits/dd8ccba78577ee1a301f65f0e8542159387313bb
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/sonic-pi/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
index 9a45ba77ca6a..221f67badc02 100644
--- a/pkgs/applications/audio/sonic-pi/default.nix
+++ b/pkgs/applications/audio/sonic-pi/default.nix
@@ -17,7 +17,7 @@
   crossguid,
   reproc,
   platform-folders,
-  ruby,
+  ruby_3_2,
   erlang,
   elixir,
   beamPackages,
@@ -40,6 +40,11 @@
   fmt,
 }:
 
+# Sonic Pi fails to build with Ruby 3.3.
+let
+  ruby = ruby_3_2;
+in
+
 stdenv.mkDerivation rec {
   pname = "sonic-pi";
   version = "4.5.1";
