From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Thu, 19 Sep 2024 17:18:34 +0000
Message-ID: <343038.rc1767307590@nixpkgs.nixlore.dev>
In-Reply-To: <343038.rc1767281497@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev> <343038.rc1767281497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#discussion_r1767307590
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  linuxPackages,
> +  kernel ? linuxPackages.kernel,
> +  ...
> +}:
> +stdenv.mkDerivation rec {

This is an unsubstantial nit. Though I also prefer avoiding `rec` (there is finalAttrs too, as a solution) there is no clear guideline on this.
