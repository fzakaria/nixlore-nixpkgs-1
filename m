From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] sasview: remove unused custom xhtml2pdf
Date: Thu, 22 Aug 2024 10:52:34 +0000
Message-ID: <336519.patch.e09759328db7@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/e09759328db79e221fca0f117088269f96b1ab58
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/sasview/xhtml2pdf.nix        | 33 -------------------
 1 file changed, 33 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/sasview/xhtml2pdf.nix

diff --git a/pkgs/applications/science/misc/sasview/xhtml2pdf.nix b/pkgs/applications/science/misc/sasview/xhtml2pdf.nix
deleted file mode 100644
index b7ace57d74af..000000000000
--- a/pkgs/applications/science/misc/sasview/xhtml2pdf.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{lib, fetchPypi, buildPythonPackage, html5lib, httplib2, nose, pillow, pypdf2, reportlab}:
-
-let
-  #xhtml2pdf specifically requires version "1.0b10" of html5lib
-  html5 = html5lib.overrideAttrs( oldAttrs: rec {
-    name = "${oldAttrs.pname}-${version}";
-    version = "1.0b10";
-    src = oldAttrs.src.override {
-      inherit version;
-      sha256 = "1yd068a5c00wd0ajq0hqimv7fd82lhrw0w3s01vbhy9bbd6xapqd";
-    };
-  });
-in
-
-buildPythonPackage rec {
-  pname = "xhtml2pdf";
-  version = "0.2.1";
-
-  buildInputs = [html5];
-  propagatedBuildInputs = [httplib2 nose pillow pypdf2 reportlab html5];
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1n9r8zdk9gc2x539fq60bhszmd421ipj8g78zmsn3njvma1az9k1";
-  };
-
-  meta = {
-    description = "Pdf converter for the ReportLab Toolkit";
-    homepage = "https://github.com/xhtml2pdf/xhtml2pdf";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ rprospero ];
-  };
-}
