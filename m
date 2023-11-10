From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apx: 1.8.2 -> 2.0.0
Date: Fri, 10 Nov 2023 13:40:55 +0000
Message-ID: <266262.c1805751550@nixpkgs.nixlore.dev>
In-Reply-To: <266262@nixpkgs.nixlore.dev>
References: <266262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266262#issuecomment-1805751550
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This helps:

```diff
--- a/pkgs/tools/package-management/apx/default.nix
+++ b/pkgs/tools/package-management/apx/default.nix
@@ -23,10 +23,13 @@ buildGoModule rec {
     substituteInPlace config/apx.json \
     --replace "/usr/share/apx/distrobox" "${distrobox}/bin/distrobox" \
     --replace "/usr/share/apx" "$out/bin/apx"
+
+    substituteInPlace settings/config.go \
+    --replace "/usr/share/apx/" "$out/share/apx/"
   '';

   postInstall = ''
-    install -D config/apx.json -t $out/etc/apx/
+    install -D config/apx.json -t $out/share/apx/
     install -D man/man1/apx.1 -t $out/man/man1/
   '';
```
