From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] desktop-file-utils: setup-hook.sh: add to *Phases __structuredAttrs-agnostically
Date: Thu, 31 Oct 2024 20:41:25 +0000
Message-ID: <352709.patch.01dc95c6d28b@nixpkgs.nixlore.dev>
In-Reply-To: <352709@nixpkgs.nixlore.dev>
References: <352709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352709/commits/01dc95c6d28b9a9cf0eb8da945d2f36349a5c281
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
