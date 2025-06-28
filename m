From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ical2orgpy: fix build
Date: Sat, 28 Jun 2025 19:59:32 +0000
Message-ID: <420831.patch.314d8b7d65b8@nixpkgs.nixlore.dev>
In-Reply-To: <420831@nixpkgs.nixlore.dev>
References: <420831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420831/commits/314d8b7d65b83379a8c79565167243ec6bfcc9ef
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/ical2orgpy/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/ical2orgpy/package.nix b/pkgs/by-name/ic/ical2orgpy/package.nix
index 1c9a10598917..ac16557769bf 100644
--- a/pkgs/by-name/ic/ical2orgpy/package.nix
+++ b/pkgs/by-name/ic/ical2orgpy/package.nix
@@ -21,13 +21,14 @@ python3Packages.buildPythonApplication rec {
 
   dependencies = with python3Packages; [
     click
-    future
     icalendar
     pytz
     tzlocal
     recurring-ical-events
   ];
 
+  pythonRemoveDeps = [ "future" ];
+
   nativeCheckInputs = with python3Packages; [
     freezegun
     pytestCheckHook
