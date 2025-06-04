From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pretix: do not escape celery args
Date: Wed, 04 Jun 2025 23:54:09 +0000
Message-ID: <414052.c2942030030@nixpkgs.nixlore.dev>
In-Reply-To: <414052@nixpkgs.nixlore.dev>
References: <414052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414052#issuecomment-2942030030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found our problem 🤦🏼 

```diff
diff --git a/hosts/pretix/default.nix b/hosts/pretix/default.nix
index cadb02cd..60d81065 100644
--- a/hosts/pretix/default.nix
+++ b/hosts/pretix/default.nix
@@ -36,7 +36,7 @@
     pretix = rec {
       enable = true;
       celery.extraArgs = [
-        "-–concurrency=2"
+        "--concurrency=2"
       ];
       gunicorn.extraArgs = [
         "--name=pretalx"
```
