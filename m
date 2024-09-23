From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xen: explain the zipListsWith mess
Date: Mon, 23 Sep 2024 00:37:48 +0000
Message-ID: <343834.patch.a20a36614245@nixpkgs.nixlore.dev>
In-Reply-To: <343834@nixpkgs.nixlore.dev>
References: <343834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343834/commits/a20a36614245f50fd7de6d61cfb9af3d34e2fe10
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/applications/virtualization/xen/generic/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
index f27e68acb296..c86c70989395 100644
--- a/pkgs/applications/virtualization/xen/generic/default.nix
+++ b/pkgs/applications/virtualization/xen/generic/default.nix
@@ -272,9 +272,9 @@ let
   #  * [CVE-1999-00003](https://www.cve.org/CVERecord?id=CVE-1999-00003)
   writeAdvisoryDescription =
     if (lib.lists.remove null (retrievePatchAttributes [ "xsa" ]) != [ ]) then
-      lib.lists.zipListsWith (a: b: a + b)
-        (lib.lists.zipListsWith (a: b: a + "**" + b + ".**\n  >")
-          (lib.lists.zipListsWith (a: b: "* [Xen Security Advisory #" + a + "](" + b + "): ")
+      lib.lists.zipListsWith (header: description: header + description) # The full patch description item (the header created below + patch.meta.longDescription)
+        (lib.lists.zipListsWith (item: title: item + "**${title}.**\n  >") # The full `header` (item + XSA title)
+          (lib.lists.zipListsWith (number: link: "* [Xen Security Advisory #${number}](${link}): ") # The `item` (number + link + formatting)
             (lib.lists.remove null (retrievePatchAttributes [ "xsa" ]))
             (
               lib.lists.remove null (retrievePatchAttributes [
