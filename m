From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/munge: ask for the optional time-sync.target
Date: Sun, 17 Dec 2023 22:24:21 +0000
Message-ID: <275080.patch.b29d689e3ad8@nixpkgs.nixlore.dev>
In-Reply-To: <275080@nixpkgs.nixlore.dev>
References: <275080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275080/commits/b29d689e3ad8f69703fb48ff68b5d0a7366ffb5c
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/munge.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/security/munge.nix b/nixos/modules/services/security/munge.nix
index be7af31607c1..c3c77489cba4 100644
--- a/nixos/modules/services/security/munge.nix
+++ b/nixos/modules/services/security/munge.nix
@@ -47,9 +47,11 @@ in
       wantedBy = [ "multi-user.target" ];
       wants = [
         "network-online.target"
+        "time-sync.target"
       ];
       after = [
         "network-online.target"
+        "time-sync.target"
       ];
 
       path = [ pkgs.munge pkgs.coreutils ];
