From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scx: add updateScript
Date: Wed, 20 Nov 2024 14:37:31 +0000
Message-ID: <357571.patch.7551aab0dcbc@nixpkgs.nixlore.dev>
In-Reply-To: <357571@nixpkgs.nixlore.dev>
References: <357571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357571/commits/7551aab0dcbc2020de1bd680401e1aa99accb5ae
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/scx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/scx/default.nix b/pkgs/os-specific/linux/scx/default.nix
index 52fd174546cf..d67f7a50bb19 100644
--- a/pkgs/os-specific/linux/scx/default.nix
+++ b/pkgs/os-specific/linux/scx/default.nix
@@ -46,6 +46,8 @@ let
             "zerocallusedregs"
           ] ++ (args.hardeningDisable or [ ]);
 
+          passthru.updateScript.command = ./update.sh;
+
           meta = (args.meta or { }) // {
             description = args.meta.description or "";
             longDescription =
