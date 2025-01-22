From: "tom barrett" <thomas.barrett@karcher.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] localproxy: patch to fix boost
Date: Wed, 22 Jan 2025 00:20:11 +0000
Message-ID: <375685.patch.3d220eb4a52a@nixpkgs.nixlore.dev>
In-Reply-To: <375685@nixpkgs.nixlore.dev>
References: <375685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375685/commits/3d220eb4a52a1b0567c779ced525d34ab9ec4976
X-GitHub-Login: nelzblooket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localproxy/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/lo/localproxy/package.nix b/pkgs/by-name/lo/localproxy/package.nix
index bd76b8468236..2a46d8501291 100644
--- a/pkgs/by-name/lo/localproxy/package.nix
+++ b/pkgs/by-name/lo/localproxy/package.nix
@@ -31,6 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/aws-samples/aws-iot-securetunneling-localproxy/commit/de8779630d14e4f4969c9b171d826acfa847822b.patch";
       hash = "sha256-11k6mRvCx72+5G/5LZZx2qnx10yfKpcAZofn8t8BD3E=";
     })
+    (fetchpatch {
+      name = "boost187.patch";
+      url = "https://github.com/aws-samples/aws-iot-securetunneling-localproxy/commit/12022770e89c6787c3eda4ca01a7cedaf2affa92.patch";
+      hash = "sha256-THY+dRkKhpbpK+wLskRjWvqr6uFuT0JMt/VHvgzKTzw=";
+      excludes = [ ".github/workflows/ci.yml" ];
+    })
   ];
 
   nativeBuildInputs = [ cmake ];
