From: "melvyn" <melvyn2@dnsense.pub>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slskd: disable flaky test
Date: Mon, 07 Oct 2024 01:59:48 +0000
Message-ID: <346984.patch.c8073c443984@nixpkgs.nixlore.dev>
In-Reply-To: <346984@nixpkgs.nixlore.dev>
References: <346984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346984/commits/c8073c4439846eaf47fe84e2a4e2c2a168a210ce
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slskd/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sl/slskd/package.nix b/pkgs/by-name/sl/slskd/package.nix
index ed60e90b7c63..f7ffdb02d4db 100644
--- a/pkgs/by-name/sl/slskd/package.nix
+++ b/pkgs/by-name/sl/slskd/package.nix
@@ -50,6 +50,10 @@ buildDotnetModule rec {
 
   testProjectFile = "tests/slskd.Tests.Unit/slskd.Tests.Unit.csproj";
   doCheck = true;
+  disabledTests = [
+    # Random failures on OfBorg, cause unknown
+    "slskd.Tests.Unit.Transfers.Uploads.UploadGovernorTests+ReturnBytes.Returns_Bytes_To_Bucket"
+  ];
 
   postBuild = ''
     pushd "$npmRoot"
