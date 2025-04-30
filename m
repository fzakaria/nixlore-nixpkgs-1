From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] check-meta: wrap maintainers attribute to include team members
Date: Wed, 30 Apr 2025 07:47:48 +0000
Message-ID: <402991.patch.d807892d1f42@nixpkgs.nixlore.dev>
In-Reply-To: <402991@nixpkgs.nixlore.dev>
References: <402991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402991/commits/d807892d1f42210129f9fc18f81e5f828150cf4d
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a work-around that resolves the issues that spawned from #400458 by adding the team members from teams declared in `meta.teams` to `meta.maintainers`, effectively restoring the original behaviour of the `maintainers` attribute, and thus allowing downstreams to keep consuming `meta.maintainers` without any extra changes to support `meta.teams`.

Follow-up to #394797.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/stdenv/generic/check-meta.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index f5e4dc5fe3c7..550aa2c02ffc 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -594,6 +594,11 @@ let
     // optionalAttrs (pos != null) {
       position = pos.file + ":" + toString pos.line;
     }
+    // {
+      maintainers =
+        attrs.meta.maintainers or [ ]
+        ++ concatMap (team: team.members or [ ]) attrs.meta.teams or [ ];
+    }
     // {
       # Expose the result of the checks for everyone to see.
       unfree = hasUnfreeLicense attrs;
