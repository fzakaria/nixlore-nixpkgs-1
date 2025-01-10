From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] desktop-file-utils: setup-hook.sh: add to *Phases __structuredAttrs-agnostically
Date: Fri, 10 Jan 2025 15:46:00 +0000
Message-ID: <372688.patch.a113f602cc5e@nixpkgs.nixlore.dev>
In-Reply-To: <372688@nixpkgs.nixlore.dev>
References: <372688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372688/commits/a113f602cc5ecebfb00b59368704298bdc7b7236
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 01dc95c6d28b9a9cf0eb8da945d2f36349a5c281)
---
 pkgs/by-name/de/desktop-file-utils/setup-hook.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/desktop-file-utils/setup-hook.sh b/pkgs/by-name/de/desktop-file-utils/setup-hook.sh
index 728070e34581..af6b3fab34ee 100644
--- a/pkgs/by-name/de/desktop-file-utils/setup-hook.sh
+++ b/pkgs/by-name/de/desktop-file-utils/setup-hook.sh
@@ -3,4 +3,4 @@ mimeinfoPreFixupPhase() {
     rm -f $out/share/applications/mimeinfo.cache
 }
 
-preFixupPhases="${preFixupPhases-} mimeinfoPreFixupPhase"
+appendToVar preFixupPhases mimeinfoPreFixupPhase
