From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/minidlna: add option
Date: Mon, 23 Sep 2024 18:24:57 +0000
Message-ID: <344018.patch.93d38a29e0e4@nixpkgs.nixlore.dev>
In-Reply-To: <344018@nixpkgs.nixlore.dev>
References: <344018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344018/commits/93d38a29e0e473731b36e5d6f8e7ea12c3e58f3d
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/minidlna.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
index 999de02f3e06..efdc9a467761 100644
--- a/nixos/modules/services/networking/minidlna.nix
+++ b/nixos/modules/services/networking/minidlna.nix
@@ -90,6 +90,11 @@ in
         example = "general,artwork,database,inotify,scanner,metadata,http,ssdp,tivo=warn";
         description = "Defines the type of messages that should be logged and down to which level of importance.";
       };
+      options.enable_subtitles = lib.mkOption {
+        type = lib.types.enum [ "yes" "no" ];
+        default = "yes";
+        description = "Enable subtitle support on unknown clients.";
+      };
       options.inotify = lib.mkOption {
         type = lib.types.enum [ "yes" "no" ];
         default = "no";
