From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installed-tests/flatpak: mark as broken
Date: Tue, 13 Aug 2024 12:49:03 +0000
Message-ID: <334375.patch.ff0dae475ec4@nixpkgs.nixlore.dev>
In-Reply-To: <334375@nixpkgs.nixlore.dev>
References: <334375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334375/commits/ff0dae475ec43b356b2814dfbe6fd36e033453c4
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installed-tests/flatpak.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/installed-tests/flatpak.nix b/nixos/tests/installed-tests/flatpak.nix
index fa191202f52d..b28bdc78cd8c 100644
--- a/nixos/tests/installed-tests/flatpak.nix
+++ b/nixos/tests/installed-tests/flatpak.nix
@@ -15,4 +15,7 @@ makeInstalledTest {
   };
 
   testRunnerFlags = [ "--timeout" "3600" ];
+
+  # Runs for multiple hours, fails on timeout or log limit exceeded
+  meta.broken = true;
 }
