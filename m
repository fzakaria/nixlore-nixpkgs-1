From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Iotools: fix werror + add psb_status package
Date: Fri, 02 May 2025 19:15:50 +0000
Message-ID: <401975.rc2072046157@nixpkgs.nixlore.dev>
In-Reply-To: <401975.patch.1aa767cd3571@nixpkgs.nixlore.dev>
References: <401975@nixpkgs.nixlore.dev> <401975.patch.1aa767cd3571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401975#discussion_r2072046157
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/psb_status/package.nix b/pkgs/by-name/ps/psb_status/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  bash,
> +  iotools,
> +  makeWrapper,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

It seems there isn't need for a C compiler here
```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
