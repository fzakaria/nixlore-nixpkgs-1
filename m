From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] photonvision: init at 2024.2.3
Date: Fri, 01 Mar 2024 10:54:06 +0000
Message-ID: <286685.rc1508825819@nixpkgs.nixlore.dev>
In-Reply-To: <286685.patch.ea7101783c47@nixpkgs.nixlore.dev>
References: <286685@nixpkgs.nixlore.dev> <286685.patch.ea7101783c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286685#discussion_r1508825819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photonvision/package.nix b/pkgs/by-name/ph/photonvision/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +, nixosTests
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "photonvision";
> +  version = "2024.2.3";
> +
> +  src = lib.getAttr stdenv.hostPlatform.system {

We probably need an ``or`` here that the code evaluates on other platforms, too.
