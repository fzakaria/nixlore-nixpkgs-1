From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerospace: init at 0.9.0-beta
Date: Fri, 30 Aug 2024 10:56:17 +0000
Message-ID: <299099.rc1738417788@nixpkgs.nixlore.dev>
In-Reply-To: <299099.patch.ed101dcd4f14@nixpkgs.nixlore.dev>
References: <299099@nixpkgs.nixlore.dev> <299099.patch.ed101dcd4f14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299099#discussion_r1738417788
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  inherit pname version meta;
> +
> +  src = fetchzip {
> +    url = "https://github.com/nikitabobko/aerospace/releases/download/v${ghReleaseVersion}/AeroSpace-v${ghReleaseVersion}.zip";
> +    hash = "sha256-UVNMjKPMUDuSKPMtLLBb3Lqu5Xocp9X99i+tPjktdbA=";
> +  };

Since you seem to prefer putting everything in the `let...in` statement, you might also want to add the `src` there and inherit it. Not a blocker, just something for consistency.
