From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless-ngx: pin imap-tools at 1.10.0
Date: Fri, 04 Jul 2025 13:07:22 +0000
Message-ID: <422413.patch.a3e2680ff374@nixpkgs.nixlore.dev>
In-Reply-To: <422413@nixpkgs.nixlore.dev>
References: <422413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422413/commits/a3e2680ff37438332086fb86ca6ccf886e974768
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperless-ngx/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 84e93dc8cb72..dc0a33887179 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -40,6 +40,17 @@ let
     packageOverrides = final: prev: {
       django = prev.django_5_1;
 
+      # TODO remove when paperless-ngx is updated past 2.17.1
+      imap-tools = prev.imap-tools.overridePythonAttrs {
+        version = "1.10.0";
+        src = fetchFromGitHub {
+          owner = "ikvk";
+          repo = "imap_tools";
+          tag = "v1.10.0";
+          hash = "sha256-lan12cHkoxCKadgyFey4ShcnwFg3Gl/VqKWlYAkvF3Y=";
+        };
+      };
+
       # tesseract5 may be overwritten in the paperless module and we need to propagate that to make the closure reduction effective
       ocrmypdf = prev.ocrmypdf.override { tesseract = tesseract5; };
     };
