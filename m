From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hoarder: don't set phases, don't overwrite fixupPhase, minor cleanups
Date: Fri, 11 Apr 2025 07:40:59 +0000
Message-ID: <397826.rc2038982694@nixpkgs.nixlore.dev>
In-Reply-To: <397826.patch.89cbfe02cee3@nixpkgs.nixlore.dev>
References: <397826@nixpkgs.nixlore.dev> <397826.patch.89cbfe02cee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397826#discussion_r2038982694
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
> @@ -46,14 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
>      # We need to pass the patched source code, so pnpm sees the patched version
>      src = stdenv.mkDerivation {

Nit
```suggestion
    src = stdenvNoCC.mkDerivation {
```
