From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Fri, 18 Oct 2024 07:56:37 +0000
Message-ID: <344039.rc1806053162@nixpkgs.nixlore.dev>
In-Reply-To: <344039.rc1781275285@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev> <344039.rc1781275285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#discussion_r1806053162
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresExtension.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +{
> +  stdenv,
> +  postgresql,
> +}:
> +
> +args:
> +(stdenv.mkDerivation args).overrideAttrs (prevAttrs: {

It'd be slightly more efficient to do it in one go.
This should be equivalent:

```diff
-(stdenv.mkDerivation args).overrideAttrs (prevAttrs: {
+let
+  adaptPgDrvArgs = finalAttrs: prevAttrs:
+    /* ... the code below ... */;
+in
+stdenv.mkDerivation (lib.extends adaptPgDrvArgs (lib.toFunction args))
```

That's using [`lib.extends`](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.fixedPoints.extends).
