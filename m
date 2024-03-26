From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] Avoid top-level `with ...;` in pkgs/tools/networking/mutt-ics/default.nix
Date: Tue, 26 Mar 2024 19:01:14 +0000
Message-ID: <299278.patch.9689233e8fb7@nixpkgs.nixlore.dev>
In-Reply-To: <299278@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278/commits/9689233e8fb7cb5a25522a0521ad03e1ca60233b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/mutt-ics/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/mutt-ics/default.nix b/pkgs/tools/networking/mutt-ics/default.nix
index a8f3ca9d2ae6..17e355fcaf45 100644
--- a/pkgs/tools/networking/mutt-ics/default.nix
+++ b/pkgs/tools/networking/mutt-ics/default.nix
@@ -1,6 +1,10 @@
 { lib, python3, fetchPypi }:
 
-with python3.pkgs; buildPythonApplication rec {
+let
+  inherit (python3.pkgs) buildPythonApplication icalendar;
+in
+
+buildPythonApplication rec {
   pname = "mutt-ics";
   version = "0.9.2";
 
