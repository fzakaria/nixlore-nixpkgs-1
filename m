From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nextcloud: Update logreader warning description
Date: Fri, 14 Feb 2025 08:47:06 +0000
Message-ID: <381983.patch.630b30d9979f@nixpkgs.nixlore.dev>
In-Reply-To: <381983@nixpkgs.nixlore.dev>
References: <381983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381983/commits/630b30d9979f38cf2215a4b12b2c3b194426b439
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is only logged as an info since https://github.com/nextcloud/logreader/pull/1449.
This was a bug in the app, since the error is not fixable by the admin due to the logging configuration.

(cherry picked from commit 9683835f04a0c1784ab2e7667ff8bedd5b084da6)
---
 nixos/modules/services/web-apps/nextcloud.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.md b/nixos/modules/services/web-apps/nextcloud.md
index 8d9aa878c287..9d49af27f55c 100644
--- a/nixos/modules/services/web-apps/nextcloud.md
+++ b/nixos/modules/services/web-apps/nextcloud.md
@@ -245,7 +245,7 @@ that are managed by Nix. If you want automatic updates it is recommended that yo
 
 ## Known warnings {#module-services-nextcloud-known-warnings}
 
-### Failed to get an iterator for log entries: Logreader application only supports "file" log_type {#module-services-nextcloud-warning-logreader}
+### Logreader application only supports "file" log_type {#module-services-nextcloud-warning-logreader}
 
 This is because
 
@@ -253,10 +253,10 @@ This is because
 * the Logreader application that allows reading logs in the admin panel is enabled
   by default and requires logs written to a file.
 
-The logreader application doesn't work, as it was the case before. The only change is that
-it complains loudly now. So nothing actionable here by default. Alternatively you can
+The logreader application doesn't work, as it was the case before.
+So nothing actionable here by default. Alternatively you can
 
-* disable the logreader application to shut up the "error".
+* disable the logreader application to shut up the "info".
 
   We can't really do that by default since whether apps are enabled/disabled is part
   of the application's state and tracked inside the database.
