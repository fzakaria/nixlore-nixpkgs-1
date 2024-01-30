From: "Tungsten842" <quantmint@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "acpid: Disable network access"
Date: Tue, 30 Jan 2024 21:50:34 +0000
Message-ID: <285100.patch.c1afcd1c8c67@nixpkgs.nixlore.dev>
In-Reply-To: <285100@nixpkgs.nixlore.dev>
References: <285100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285100/commits/c1afcd1c8c677bd0c5146b2f89c55233e3aa9421
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/acpid.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/hardware/acpid.nix b/nixos/modules/services/hardware/acpid.nix
index 6021aad09f45..821f4ef205fc 100644
--- a/nixos/modules/services/hardware/acpid.nix
+++ b/nixos/modules/services/hardware/acpid.nix
@@ -135,7 +135,6 @@ in
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
-        PrivateNetwork = true;
         ExecStart = escapeShellArgs
           ([ "${pkgs.acpid}/bin/acpid"
              "--foreground"
