From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vmctl: init at v0.99-unstable-2024-05-14
Date: Mon, 24 Jun 2024 08:39:13 +0000
Message-ID: <321521.rc1650585790@nixpkgs.nixlore.dev>
In-Reply-To: <321521.patch.afd9d6012029@nixpkgs.nixlore.dev>
References: <321521@nixpkgs.nixlore.dev> <321521.patch.afd9d6012029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321521#discussion_r1650585790
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vm/vmctl/package.nix b/pkgs/by-name/vm/vmctl/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  lib,
> +  stdenv,
> +  bash,
> +  shellcheck,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {

By the way, you can probably get by without a C toolchain here.

```suggestion
  stdenvNoCC,
  bash,
  shellcheck,
  fetchFromGitHub,
}:

stdenvNoCC.mkDerivation {
```
