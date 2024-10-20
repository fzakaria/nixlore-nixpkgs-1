From: "diniamo" <diniamo53@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/transmission: fix the type of `settings.umask`
Date: Sun, 20 Oct 2024 19:04:27 +0000
Message-ID: <350085.patch.38bc6ac8f9d1@nixpkgs.nixlore.dev>
In-Reply-To: <350085@nixpkgs.nixlore.dev>
References: <350085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350085/commits/38bc6ac8f9d1b49b35ca54ec0f4d727b513db363
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/torrent/transmission.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
index 23f94d92042f..4d44ee56becd 100644
--- a/nixos/modules/services/torrent/transmission.nix
+++ b/nixos/modules/services/torrent/transmission.nix
@@ -176,13 +176,18 @@ in
               description = "Executable to be run at torrent completion.";
             };
             umask = mkOption {
-              type = types.str;
-              default = "022";
+              type = types.either types.int types.str;
+              default = if cfg.package == pkgs.transmission_3 then 18 else "022";
+              defaultText = literalExpression "if cfg.package == pkgs.transmission_3 then 18 else \"022\"";
               description = ''
                 Sets transmission's file mode creation mask.
                 See the umask(2) manpage for more information.
                 Users who want their saved torrents to be world-writable
-                may want to set this value to `000`.
+                may want to set this value to 0/`"000"`.
+
+                Keep in mind, that if you are using Transmission 3, this has to
+                be passed as a base 10 integer, whereas Transmission 4 takes
+                an octal number in a string instead.
               '';
             };
             utp-enabled = mkOption {
