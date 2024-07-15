From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ntpd-rs: disable testsuite, too flaky
Date: Mon, 15 Jul 2024 17:58:20 +0000
Message-ID: <327441.patch.f2a6b12af7bb@nixpkgs.nixlore.dev>
In-Reply-To: <327441@nixpkgs.nixlore.dev>
References: <327441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327441/commits/f2a6b12af7bb1160c214b83aa3ecd9a73dd2cba3
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntpd-rs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
index 055ec97b491b..3e7c35227c33 100644
--- a/pkgs/by-name/nt/ntpd-rs/package.nix
+++ b/pkgs/by-name/nt/ntpd-rs/package.nix
@@ -40,6 +40,9 @@ rustPlatform.buildRustPackage rec {
     source utils/generate-man.sh
   '';
 
+  # lots of flaky tests
+  doCheck = false;
+
   checkFlags = [
     # doesn't find the testca
     "--skip=daemon::keyexchange::tests"
