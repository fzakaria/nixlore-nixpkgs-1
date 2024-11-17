From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixosTests.systemd-repart.create-root: fix node filesystem config
Date: Sun, 17 Nov 2024 21:59:51 +0000
Message-ID: <356818.patch.97c9cb713b68@nixpkgs.nixlore.dev>
In-Reply-To: <356818@nixpkgs.nixlore.dev>
References: <356818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356818/commits/97c9cb713b681befd22ccc70484ebd3788923c3a
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/systemd-repart.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/systemd-repart.nix b/nixos/tests/systemd-repart.nix
index d16783444c71..ab81ec0f370a 100644
--- a/nixos/tests/systemd-repart.nix
+++ b/nixos/tests/systemd-repart.nix
@@ -151,6 +151,7 @@ in
       }:
       {
         virtualisation.useDefaultFilesystems = false;
+        virtualisation.mountHostNixStore = false;
         virtualisation.fileSystems = {
           "/" = {
             device = "/dev/disk/by-partlabel/created-root";
