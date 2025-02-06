From: "schoettl" <schoettl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bookstack: themes folder is not exposed to /var/lib/bookstack
Date: Thu, 06 Feb 2025 20:03:42 +0000
Message-ID: <379899.c2640878965@nixpkgs.nixlore.dev>
In-Reply-To: <379899@nixpkgs.nixlore.dev>
References: <379899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379899#issuecomment-2640878965
X-GitHub-Login: schoettl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/servers/web-apps/bookstack/default.nix b/pkgs/servers/web-apps/bookstack/default.nix
index 46a4e1e0b564..c18678c90dca 100644
--- a/pkgs/servers/web-apps/bookstack/default.nix
+++ b/pkgs/servers/web-apps/bookstack/default.nix
@@ -17,10 +17,11 @@ let
         installPhase =
           attrs.installPhase
           + ''
-            rm -R $out/storage $out/public/uploads
+            rm -R $out/storage $out/public/uploads $out/themes
             ln -s ${dataDir}/.env $out/.env
             ln -s ${dataDir}/storage $out/storage
             ln -s ${dataDir}/public/uploads $out/public/uploads
+            ln -s ${dataDir}/themes $out/themes
           '';
       });

```

I think this could be the solution but I could't test it yet. Should I try to provide a PR by myself or is it easy and quick to do for you, @ymarkus ?
