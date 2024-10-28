From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretalx: disable racy test
Date: Mon, 28 Oct 2024 16:21:15 +0000
Message-ID: <351927.patch.905d7cf77ebd@nixpkgs.nixlore.dev>
In-Reply-To: <351927@nixpkgs.nixlore.dev>
References: <351927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351927/commits/905d7cf77ebdccd01480fad483ad0eaed5ab3889
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one works with high worker counts, but fails on hydra when using
just two workers.
---
 pkgs/by-name/pr/pretalx/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 9a87f52958b0..78fdd3f34b66 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -220,6 +220,8 @@ python.pkgs.buildPythonApplication rec {
     "test_schedule_page_text_table"
     "test_schedule_page_text_wrong_format"
     "test_versioned_schedule_page"
+    # Test is racy
+    "test_can_reset_password_by_email"
   ];
 
   passthru = {
