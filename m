From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: init at 2.5.0
Date: Thu, 11 Apr 2024 09:28:49 +0000
Message-ID: <303010.r1993706100@nixpkgs.nixlore.dev>
In-Reply-To: <303010@nixpkgs.nixlore.dev>
References: <303010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303010#pullrequestreview-1993706100
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds for me with this patch

```
@@ -48,15 +47,10 @@ buildGoModule rec {
   doCheck = true;
 
   preCheck = ''
-    OLD_DIR=$PWD
     export HOME=$(mktemp -d)
     cd $HOME
   '';
 
-  preInstall = ''
-    if [ -n "$OLD_DIR" ]; then cd "$OLD_DIR"; fi
-  '';
-
   meta = with lib; {
     homepage = "https://fyne.io";
     description = "A GUI library and tools for golang";

```
