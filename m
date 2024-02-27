From: "Colton Donnelly" <colton@donn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.meta.availableOn: add example in documentation
Date: Tue, 27 Feb 2024 19:47:49 +0000
Message-ID: <291909.patch.3698be4ee605@nixpkgs.nixlore.dev>
In-Reply-To: <291909@nixpkgs.nixlore.dev>
References: <291909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291909/commits/3698be4ee605e664efa8fe9afe7ba9a8691b01b2
X-GitHub-Login: cdmistman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/lib/meta.nix b/lib/meta.nix
index 5d5f71d6c3cb..f4525a091031 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -112,6 +112,10 @@ rec {
           platform, or `meta.platforms` is not present.
 
        2. None of `meta.badPlatforms` pattern matches the given platform.
+
+     Example:
+       lib.meta.availableOn { system = "aarch64-darwin"; } pkg.zsh
+       => true
   */
   availableOn = platform: pkg:
     ((!pkg?meta.platforms) || any (platformMatch platform) pkg.meta.platforms) &&
