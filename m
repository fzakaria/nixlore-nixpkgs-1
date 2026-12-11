From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] masscan: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:26:54 +0000
Message-ID: <601013.patch.0f94bb9bdf96@nixpkgs.nixlore.dev>
In-Reply-To: <601013@nixpkgs.nixlore.dev>
References: <601013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601013/commits/0f94bb9bdf9602019005141899ea4ecdb811c183
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/masscan/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/masscan/package.nix b/pkgs/by-name/ma/masscan/package.nix
index c9eadc25de5a..04600242d153 100644
--- a/pkgs/by-name/ma/masscan/package.nix
+++ b/pkgs/by-name/ma/masscan/package.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace Makefile --replace "-pm755" "-pDm755"
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     installShellFiles
