From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocaml fails to build on hydra aarch64-darwin
Date: Tue, 05 Nov 2024 05:48:00 +0000
Message-ID: <350394.c2456288054@nixpkgs.nixlore.dev>
In-Reply-To: <350394@nixpkgs.nixlore.dev>
References: <350394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350394#issuecomment-2456288054
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The build command causes this. In our overlays we don’t have the flakiness issue and we build OCaml with `make defaultentry`. There’s no need to run `make bootstrap`
> 
> changing to `defaultentry` is easy enough:
> 
> I can setup a PR tho I have no idea what the difference in targets mean


it'd rather be

```diff
diff --git a/pkgs/development/compilers/ocaml/Makefile.nixpkgs b/pkgs/development/compilers/ocaml/Makefile.nixpkgs
index 2d6457852fc9..52bf27d28a88 100644
--- a/pkgs/development/compilers/ocaml/Makefile.nixpkgs
+++ b/pkgs/development/compilers/ocaml/Makefile.nixpkgs
@@ -12,5 +12,5 @@ nixpkgs_world:  
 nixpkgs_world_bootstrap_world_opt:
-	$(MAKE) world
-	$(MAKE) bootstrap
- 	$(MAKE) world.opt
+	$(MAKE) defaultentry
```
