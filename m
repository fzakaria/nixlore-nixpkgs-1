From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onionshare: change url_quote import source
Date: Wed, 14 Feb 2024 23:00:39 +0000
Message-ID: <288897.patch.d963d854c79a@nixpkgs.nixlore.dev>
In-Reply-To: <288897@nixpkgs.nixlore.dev>
References: <288897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288897/commits/d963d854c79aa925707b4d53423dcf1372a63abf
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/onionshare/default.nix         |  1 +
 .../networking/onionshare/url_quote.patch     | 23 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/networking/onionshare/url_quote.patch

diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
index 6cb15ad685d9..9c28571d789f 100644
--- a/pkgs/applications/networking/onionshare/default.nix
+++ b/pkgs/applications/networking/onionshare/default.nix
@@ -77,6 +77,7 @@ rec {
         inherit tor meek obfs4 snowflake;
         inherit (tor) geoip;
       })
+      ./url_quote.patch
     ];
     propagatedBuildInputs = [
       colorama
diff --git a/pkgs/applications/networking/onionshare/url_quote.patch b/pkgs/applications/networking/onionshare/url_quote.patch
new file mode 100644
index 000000000000..990b204eb5f7
--- /dev/null
+++ b/pkgs/applications/networking/onionshare/url_quote.patch
@@ -0,0 +1,23 @@
+--- a/onionshare_cli/web/send_base_mode.py
++++ b/onionshare_cli/web/send_base_mode.py
+@@ -25,8 +25,7 @@ import mimetypes
+ import gzip
+ from flask import Response, request
+ from unidecode import unidecode
+-from werkzeug.urls import url_quote
+-
++from urllib.parse import quote as url_quote
+ 
+ class SendBaseModeWeb:
+     """
+--- a/onionshare_cli/web/share_mode.py
++++ b/onionshare_cli/web/share_mode.py
+@@ -29,7 +29,7 @@ from datetime import datetime, timezone
+ from flask import Response, request, render_template, make_response, abort
+ from unidecode import unidecode
+ from werkzeug.http import parse_date, http_date
+-from werkzeug.urls import url_quote
++from urllib.parse import quote as url_quote
+ 
+ from .send_base_mode import SendBaseModeWeb
+ 
