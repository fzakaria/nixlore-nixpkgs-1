From: "Jana Steuernagel" <jana@jsteuernagel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wyoming-faster-whisper: remove ProcSubset protection
Date: Mon, 13 Jan 2025 13:56:40 +0000
Message-ID: <373454.patch.a473760efb93@nixpkgs.nixlore.dev>
In-Reply-To: <373454@nixpkgs.nixlore.dev>
References: <373454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373454/commits/a473760efb938055d1f820ec1e5b79a79ff26bcb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ProcSubset protection blocks faster-whisper from parsing /proc/cpuinfo
This results in a fallback to a suboptimal processing method, causing
processing times to be unnecessarily long

(cherry picked from commit d9ff154b746708267cedb1dd6fffee1afb563754)
---
 .../services/home-automation/wyoming/faster-whisper.nix        | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
index 69407efba0c6..25216689599d 100644
--- a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
@@ -273,7 +273,8 @@ in
             ProtectKernelTunables = true;
             ProtectControlGroups = true;
             ProtectProc = "invisible";
-            ProcSubset = "pid";
+            # "all" is required because faster-whisper accesses /proc/cpuinfo to determine cpu capabilities
+            ProcSubset = "all";
             RestrictAddressFamilies = [
               "AF_INET"
               "AF_INET6"
