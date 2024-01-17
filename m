From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ksmbd-tools: install systemd unit
Date: Wed, 17 Jan 2024 11:32:49 +0000
Message-ID: <281523.patch.aa4baefc6300@nixpkgs.nixlore.dev>
In-Reply-To: <281523@nixpkgs.nixlore.dev>
References: <281523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281523/commits/aa4baefc630013c1f3f69a4ae7f876e84f00c946
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ksmbd-tools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/ksmbd-tools/default.nix b/pkgs/os-specific/linux/ksmbd-tools/default.nix
index edb9ce3fb8b7..dd429b295990 100644
--- a/pkgs/os-specific/linux/ksmbd-tools/default.nix
+++ b/pkgs/os-specific/linux/ksmbd-tools/default.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
   patches = [ ./0001-skip-installing-example-configuration.patch ];
   mesonFlags = [
     "-Drundir=/run"
+    "-Dsystemdsystemunitdir=lib/systemd/system"
     "--sysconfdir /etc"
   ];
 
