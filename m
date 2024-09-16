From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/buildbot: fix usage of escapeStr
Date: Mon, 16 Sep 2024 11:35:21 +0000
Message-ID: <342276.patch.53eac0b4de53@nixpkgs.nixlore.dev>
In-Reply-To: <342276@nixpkgs.nixlore.dev>
References: <342276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342276/commits/53eac0b4de531381f7ae119ae61689b4e94e71bf
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/buildbot/master.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
index d744b73bf158..300e4e72a01e 100644
--- a/nixos/modules/services/continuous-integration/buildbot/master.nix
+++ b/nixos/modules/services/continuous-integration/buildbot/master.nix
@@ -16,10 +16,10 @@ let
     c = BuildmasterConfig = dict(
      workers       = [${lib.concatStringsSep "," cfg.workers}],
      protocols     = { 'pb': {'port': ${toString cfg.pbPort} } },
-     title         = '${lib.escapeStr cfg.title}',
-     titleURL      = '${lib.escapeStr cfg.titleUrl}',
-     buildbotURL   = '${lib.escapeStr cfg.buildbotUrl}',
-     db            = dict(db_url='${lib.escapeStr cfg.dbUrl}'),
+     title         = '${escapeStr cfg.title}',
+     titleURL      = '${escapeStr cfg.titleUrl}',
+     buildbotURL   = '${escapeStr cfg.buildbotUrl}',
+     db            = dict(db_url='${escapeStr cfg.dbUrl}'),
      www           = dict(port=${toString cfg.port}),
      change_source = [ ${lib.concatStringsSep "," cfg.changeSource} ],
      schedulers    = [ ${lib.concatStringsSep "," cfg.schedulers} ],
