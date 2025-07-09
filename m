From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jib-cli: init at 0.13.0
Date: Wed, 09 Jul 2025 16:10:38 +0000
Message-ID: <421200.rc2195426011@nixpkgs.nixlore.dev>
In-Reply-To: <421200.patch.bc2146534ec5@nixpkgs.nixlore.dev>
References: <421200@nixpkgs.nixlore.dev> <421200.patch.bc2146534ec5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421200#discussion_r2195426011
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jib-cli/package.nix b/pkgs/by-name/ji/jib-cli/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "jib-cli";
> +  version = "0.13.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/GoogleContainerTools/jib/releases/download/v${finalAttrs.version}-cli/jib-jre-${finalAttrs.version}.zip";
> +    hash = "sha256-6PakdmIh5tOBcia47hR5LEVT5WBeeaSFWPDTvvIeBGE=";
> +  };

If you are extracting archives, you should use fetchzip.
