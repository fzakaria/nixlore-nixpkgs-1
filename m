From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/33] doc/beam: fix suggested dependencies in the service example
Date: Mon, 22 Jan 2024 05:30:44 +0000
Message-ID: <282795.patch.a04d7086db4d@nixpkgs.nixlore.dev>
In-Reply-To: <282795@nixpkgs.nixlore.dev>
References: <282795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282795/commits/a04d7086db4db41b1e6bedeb164e50af71c4ae78
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you require network-online.target (which we really only put in here
conservatively, it's often not necessary), you want to be ordered after
it. We can change After=network.target to After=network-online.target,
because the latter is transitively After the former.
---
 doc/languages-frameworks/beam.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index 1e83d4b93c7c..c03aeb1a3645 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -237,7 +237,7 @@ in
 {
   systemd.services.${release_name} = {
     wantedBy = [ "multi-user.target" ];
-    after = [ "network.target" "postgresql.service" ];
+    after = [ "network-online.target" "postgresql.service" ];
     # note that if you are connecting to a postgres instance on a different host
     # postgresql.service should not be included in the requires.
     requires = [ "network-online.target" "postgresql.service" ];
