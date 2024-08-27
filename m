From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/53] nixos/services.plausible: fmt
Date: Tue, 27 Aug 2024 20:59:19 +0000
Message-ID: <337799.patch.5054c0bade34@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/5054c0bade34e86ce5df83bf48804e5caa38a60f
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/plausible.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
index d7b3e6028de9..12f3204ea534 100644
--- a/nixos/modules/services/web-apps/plausible.nix
+++ b/nixos/modules/services/web-apps/plausible.nix
@@ -268,7 +268,9 @@ in
               SMTP_USER_NAME = cfg.mail.smtp.user;
             });
 
-          path = [ cfg.package ] ++ lib.optional cfg.database.postgres.setup config.services.postgresql.package;
+          path = [
+            cfg.package
+          ] ++ lib.optional cfg.database.postgres.setup config.services.postgresql.package;
           script = ''
             # Elixir does not start up if `RELEASE_COOKIE` is not set,
             # even though we set `RELEASE_DISTRIBUTION=none` so the cookie should be unused.
