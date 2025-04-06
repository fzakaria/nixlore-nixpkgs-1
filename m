From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/transmission: use Type=notify for systemd service
Date: Sun, 06 Apr 2025 19:21:13 +0000
Message-ID: <396630.patch.e39ab468e0ca@nixpkgs.nixlore.dev>
In-Reply-To: <396630@nixpkgs.nixlore.dev>
References: <396630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396630/commits/e39ab468e0ca18f8a90e8777fd7bc378b530e5ba
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/transmission.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 65501ecf7f4c..adf4a5a24680 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -366,6 +366,7 @@ in
       };
 
       serviceConfig = {
+        Type = "notify";
         # Use "+" because credentialsFile may not be accessible to User= or Group=.
         ExecStartPre = [
           (
