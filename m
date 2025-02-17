From: "SharzyL" <me@sharzy.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beancount: set passthru.skipBulkUpdate
Date: Mon, 17 Feb 2025 13:08:04 +0000
Message-ID: <382819.patch.454c64c5104b@nixpkgs.nixlore.dev>
In-Reply-To: <382819@nixpkgs.nixlore.dev>
References: <382819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382819/commits/454c64c5104b7adb7ab68689778b9e389ac45622
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/beancount/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/beancount/default.nix b/pkgs/development/python-modules/beancount/default.nix
index e530a39933c1..0422014ac36f 100644
--- a/pkgs/development/python-modules/beancount/default.nix
+++ b/pkgs/development/python-modules/beancount/default.nix
@@ -49,6 +49,10 @@ buildPythonPackage rec {
     pytest
   ];
 
+  # beancount cannot be directly bumped to 3.x
+  # e.g. https://github.com/NixOS/nixpkgs/issues/380197
+  passthru.skipBulkUpdate = true;
+
   meta = with lib; {
     homepage = "https://github.com/beancount/beancount";
     description = "Double-entry bookkeeping computer language";
