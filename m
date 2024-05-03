From: "Tyler Langlois" <tjl@byu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nomad: change dropPrivileges default to false
Date: Fri, 03 May 2024 03:54:59 +0000
Message-ID: <308703.patch.9ed3ca4a5c2e@nixpkgs.nixlore.dev>
In-Reply-To: <308703@nixpkgs.nixlore.dev>
References: <308703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308703/commits/9ed3ca4a5c2ed41d28af763e3b90163162b34b89
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rootless nomad is more appealing from an operational security
perspective, but upstream indicates that rootless nomad is _not_ yet a
supported mode of operation an may exhibit unexpected behavior. This
change keeps the option available, but changes the default to what
upstream recommends.[1]

I came across this because after updating my nomad deployment, the
Docker driver suddenly stopped working, and this was the only way I
was able to resolve it (despite ensuring appropriate group membership,
correct cgroups, etc.)

[1]: https://github.com/hashicorp/nomad/issues/13669
---
 nixos/modules/services/networking/nomad.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
index a30622ac8548..c6e417449e87 100644
--- a/nixos/modules/services/networking/nomad.nix
+++ b/nixos/modules/services/networking/nomad.nix
@@ -25,7 +25,7 @@ in
 
       dropPrivileges = mkOption {
         type = types.bool;
-        default = true;
+        default = false;
         description = ''
           Whether the nomad agent should be run as a non-root nomad user.
         '';
