From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freediameter: init at 1.5.0-unstable-2025-03-16
Date: Fri, 02 May 2025 08:07:26 +0000
Message-ID: <403214.rc2071255039@nixpkgs.nixlore.dev>
In-Reply-To: <403214.patch.b791dac98f77@nixpkgs.nixlore.dev>
References: <403214@nixpkgs.nixlore.dev> <403214.patch.b791dac98f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403214#discussion_r2071255039
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freediameter/package.nix b/pkgs/by-name/fr/freediameter/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  flex,
> +  bison,
> +  lksctp-tools,
> +  libidn2,
> +  libgcrypt,
> +  gnutls,
> +  fetchFromGitHub,
> +  unstableGitUpdater,

Bit of a nit, but let's sort our inputs in the following order: builder, build-time deps, run-time deps, update script

```suggestion
  lib,
  stdenv,
  fetchFromGitHub,
  bison,
  cmake,
  flex,
  pkg-config,
  gnutls,
  libgcrypt,
  libidn2,
  lksctp-tools,
  unstableGitUpdater,
```
