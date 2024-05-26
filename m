From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] akkoma: 3.13.1 -> 3.13.2
Date: Sun, 26 May 2024 19:17:56 +0000
Message-ID: <313794.c2132369530@nixpkgs.nixlore.dev>
In-Reply-To: <313794@nixpkgs.nixlore.dev>
References: <313794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313794#issuecomment-2132369530
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have added the patches suggested by @illdefined, everything seems to work locally but not certain which confinement tests need run.

Just `nixosTests.akkoma-confined`.

> > I suggest the following patch to deal with `RUNTIME_DIRECTORY` containing multiple directories:
> 
> Note that this is assuming that `/run/akkoma` comes first in the list, and would fail if it were `/run/confinement/akkoma` which is an inaccessible path.

I suppose that `lib.mkBefore` should take care of that:

```
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index b89c90b4cfd5..1f3653c9bd13 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -984,7 +984,7 @@ in {
         RemainAfterExit = true;
         UMask = "0077";
 
-        RuntimeDirectory = "akkoma";
+        RuntimeDirectory = mkBefore [ "akkoma" ];
 
         ExecStart = mkMerge [
           (mkIf (cfg.dist.cookie == null) [ genScript ])
```
