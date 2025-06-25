From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] libcap_ng: enable check
Date: Wed, 25 Jun 2025 18:47:02 +0000
Message-ID: <420001.patch.075b80a4caa6@nixpkgs.nixlore.dev>
In-Reply-To: <420001@nixpkgs.nixlore.dev>
References: <420001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420001/commits/075b80a4caa665d3e6403954aed602a44bf3a8fe
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcap_ng/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index eb67900b5e33..6fcf930cccd4 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -47,6 +47,10 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  # assumption: build machine runs linux kernel 5.0 or newer
+  # see https://github.com/stevegrubb/libcap-ng?tab=readme-ov-file#note-to-distributions
+  doCheck = true;
+
   meta = {
     changelog = "https://people.redhat.com/sgrubb/libcap-ng/ChangeLog";
     description = "Library for working with POSIX capabilities";
