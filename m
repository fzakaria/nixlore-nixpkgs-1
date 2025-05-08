From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests/playwright-python: fix text to look for
Date: Thu, 08 May 2025 10:39:43 +0000
Message-ID: <405196.patch.5d205401b1ae@nixpkgs.nixlore.dev>
In-Reply-To: <405196@nixpkgs.nixlore.dev>
References: <405196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405196/commits/5d205401b1aee9ae4da3011c925ef4330ee1c20e
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Nix Manual now includes its release in the middle of the title,
i.e. "Nix 2.28.1 Reference Manual", so we just use a regex
---
 nixos/tests/playwright-python.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/playwright-python.nix b/nixos/tests/playwright-python.nix
index 02d7b1cc5b9d..e479f3a91517 100644
--- a/nixos/tests/playwright-python.nix
+++ b/nixos/tests/playwright-python.nix
@@ -21,6 +21,7 @@ import ./make-test-python.nix (
             }
             ''
               import sys
+              import re
               from playwright.sync_api import sync_playwright
               from playwright.sync_api import expect
 
@@ -29,6 +30,7 @@ import ./make-test-python.nix (
                 "firefox": {},
                 "webkit": {}
               }
+              needle = re.compile("Nix.*Reference Manual")
               if len(sys.argv) != 3 or sys.argv[1] not in browsers.keys():
                   print(f"usage: {sys.argv[0]} [{'|'.join(browsers.keys())}] <url>")
                   sys.exit(1)
@@ -42,7 +44,7 @@ import ./make-test-python.nix (
                   context = browser.new_context()
                   page = context.new_page()
                   page.goto(url)
-                  expect(page.get_by_text("Nix Reference Manual")).to_be_visible()
+                  expect(page.get_by_text(needle)).to_be_visible()
             ''
           )
         ];
