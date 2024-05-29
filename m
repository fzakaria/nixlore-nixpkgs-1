From: "Vika" <vsh@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sftpgo: mark as unfreeRedistributable
Date: Wed, 29 May 2024 16:10:14 +0000
Message-ID: <315671.patch.c4f43125291a@nixpkgs.nixlore.dev>
In-Reply-To: <315671@nixpkgs.nixlore.dev>
References: <315671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315671/commits/c4f43125291aa1d0778506b02200df1654a123d7
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #315154.

New Web UI uses an unfree web theme, and as a result it...

> is allowed for use only within the SFTPGo product and therefore
> cannot be used in derivative works/products without an explicit
> grant from the SFTPGo Team (support@sftpgo.com).

This makes the entire package unfree, which the [SFTPGo license
compliance page][1] supports:

> If you modify SFTPGo's source code and are therefore creating a
> derivative work:
>
> 1. ...
> 2. ...
> 3. You cannot use the UI theme based on KeenThemes because it is
> based on a proprietary theme that we purchased and the WebAdmin and
> WebClient components created using this theme can only be used only
> within SFTPGo and not in derivative works. You must develop and
> maintain your own UI components or adapt the WebAdmin/WebClient
> included in SFTPGo up to version 2.5.6.

@JohnRTitor noted that building from source might not be derivative
work, therefore marking as `unfreeRedistributable`.

[1]: https://sftpgo.com/compliance.html

Co-authored-by: Masum Reza <masumrezarock100@gmail.com>
(cherry picked from commit bd887df3f2f56d32fdb0340e6e7210d64e64bc32)
---
 pkgs/servers/sftpgo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sftpgo/default.nix b/pkgs/servers/sftpgo/default.nix
index 9e7f1b6b456c..8330b5cff97d 100644
--- a/pkgs/servers/sftpgo/default.nix
+++ b/pkgs/servers/sftpgo/default.nix
@@ -58,7 +58,7 @@ buildGoModule rec {
       local filesystem, encrypted local filesystem, S3 (compatible) Object Storage,
       Google Cloud Storage, Azure Blob Storage, SFTP.
     '';
-    license = licenses.agpl3Only;
+    license = with licenses; [ agpl3Only unfreeRedistributable ]; # Software is AGPLv3, web UI is unfree
     maintainers = with maintainers; [ thenonameguy yayayayaka ];
     mainProgram = "sftpgo";
   };
