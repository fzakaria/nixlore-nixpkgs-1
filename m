From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/users-groups: add new xdg-compliant paths to `environment.profiles`
Date: Thu, 19 Oct 2023 18:54:58 +0000
Message-ID: <262129.patch.fe829ca1b725@nixpkgs.nixlore.dev>
In-Reply-To: <262129@nixpkgs.nixlore.dev>
References: <262129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262129/commits/fe829ca1b725998f25e2a5e19145d1d53778b229
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Effectively #241518 & #260764. This is also relevant for 23.05 because
Nix 2.17 is available there as well!

Co-authored-by: Matthew_Cash <matthew@matthew-cash.com>
Co-authored-by: Gerg-L <GregLeyda@proton.me>
---
 nixos/modules/config/users-groups.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index d1e9c8072eac..f7870e01b31b 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -686,6 +686,8 @@ in {
 
     environment.profiles = [
       "$HOME/.nix-profile"
+      "\${XDG_STATE_HOME}/nix/profile"
+      "$HOME/.local/state/nix/profile"
       "/etc/profiles/per-user/$USER"
     ];
 
