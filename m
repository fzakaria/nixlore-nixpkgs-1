From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cq: init at 2024.06.24-12.10
Date: Mon, 24 Jun 2024 09:23:18 +0000
Message-ID: <321821.rc1650667095@nixpkgs.nixlore.dev>
In-Reply-To: <321821.patch.a677b148fb7e@nixpkgs.nixlore.dev>
References: <321821@nixpkgs.nixlore.dev> <321821.patch.a677b148fb7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321821#discussion_r1650667095
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cq/cq/package.nix b/pkgs/by-name/cq/cq/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +buildGraalvmNativeImage rec {
> +  pname = "cq";
> +  version = "2024.02.13-23.14";
> +
> +  # we need both src (the prebuild jar)
> +  src = fetchurl {
> +    url = "https://github.com/markus-wa/cq/releases/download/${version}/cq.jar";
> +    sha256 = "sha256-JQp9fBR7jhenXcXSVMFsWosKUsjNxWVU+QnTz0X+dwk=";

The convention these days is to use `hash =` instead of `sha256 =` (like you did for build-src below)
