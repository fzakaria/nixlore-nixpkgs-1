From: "Niols" <niols@niols.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Document `writeShellApplication`'s `excludeShellChecks` option
Date: Fri, 08 Dec 2023 00:04:22 +0000
Message-ID: <272796.patch.fa0dba47231f@nixpkgs.nixlore.dev>
In-Reply-To: <272796@nixpkgs.nixlore.dev>
References: <272796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272796/commits/fa0dba47231fb78daa69e0789101ca5f8e9d2574
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/build-helpers/trivial-build-helpers.chapter.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
index a0cda86a6607..4130dd7cc6d2 100644
--- a/doc/build-helpers/trivial-build-helpers.chapter.md
+++ b/doc/build-helpers/trivial-build-helpers.chapter.md
@@ -157,6 +157,7 @@ writeShellApplication {
   name = "show-nixos-org";
 
   runtimeInputs = [ curl w3m ];
+  excludeShellChecks = [ "SC2016" ];
 
   text = ''
     curl -s 'https://nixos.org' | w3m -dump -T text/html
@@ -166,7 +167,7 @@ writeShellApplication {
 
 Unlike with normal `writeShellScriptBin`, there is no need to manually write out `${curl}/bin/curl`, setting the PATH
 was handled by `writeShellApplication`. Moreover, the script is being checked with `shellcheck` for more strict
-validation.
+validation, apart from check SC2016 that is being excluded.
 
 ## `symlinkJoin` {#trivial-builder-symlinkJoin}
 
