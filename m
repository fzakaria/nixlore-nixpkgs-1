From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maskprocessor: init at 0.73
Date: Sun, 12 Jan 2025 16:45:47 +0000
Message-ID: <371349.rc1912490201@nixpkgs.nixlore.dev>
In-Reply-To: <371349.patch.d4b5a6b19cba@nixpkgs.nixlore.dev>
References: <371349@nixpkgs.nixlore.dev> <371349.patch.d4b5a6b19cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371349#discussion_r1912490201
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maskprocessor/package.nix b/pkgs/by-name/ma/maskprocessor/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  versionCheckHook,
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
Not a blocker, but it would be better to use the `finalAttrs` pattern. It makes overriding easier.
