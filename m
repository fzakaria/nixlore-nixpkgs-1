From: "Ben Millwood" <thebenmachine+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/nginx: don't duplicate HSTS option defaults
Date: Mon, 21 Oct 2024 18:30:15 +0000
Message-ID: <350302.patch.fc5adb398a02@nixpkgs.nixlore.dev>
In-Reply-To: <350302@nixpkgs.nixlore.dev>
References: <350302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350302/commits/fc5adb398a02391ca56db2ee27f0b92a22a0a16f
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/nginx/vhost-options.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index b2751c766d51..ab2a87796919 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -239,11 +239,10 @@ with lib;
         default = false;
         description = ''
           Whether to enable HTTP Strict Transport Security (HSTS). This sends
-          the header "strict-transport-security: max-age=63072000" on all
+          the header "strict-transport-security: max-age=N" on all
           responses, which tells clients to refuse to use an insecure HTTP
-          connection for this host for the next 63072000 seconds (approximately
-          2 years), or for the duration specified by
-          `strictTransportSecurity.seconds` if set. This helps protects against
+          connection for this host for the next N seconds, where N is specified
+          by `strictTransportSecurity.seconds`. This helps protects against
           man-in-the-middle attacks that e.g. block HTTPS connections in the
           hope that the client will fall back to an insecure HTTP connection,
           which can be intercepted and modified.
