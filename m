From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfposter: unbreak
Date: Fri, 03 Jan 2025 17:23:02 +0000
Message-ID: <370674.patch.6fb35933b5fe@nixpkgs.nixlore.dev>
In-Reply-To: <370674@nixpkgs.nixlore.dev>
References: <370674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370674/commits/6fb35933b5fe0f921a1ae728c036c18b9bd9dc52
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfposter/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pd/pdfposter/package.nix b/pkgs/by-name/pd/pdfposter/package.nix
index f4f36d3291f7..e241327cf2de 100644
--- a/pkgs/by-name/pd/pdfposter/package.nix
+++ b/pkgs/by-name/pd/pdfposter/package.nix
@@ -12,6 +12,7 @@ let
       pypdf2 = super.pypdf2.overridePythonAttrs (oldAttrs: rec {
         version = "2.11.1";
         format = "setuptools";
+        pyproject = null;
         src = fetchPypi {
           pname = "PyPDF2";
           inherit version;
