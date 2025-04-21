From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-cmake: init at 4.1.1
Date: Mon, 21 Apr 2025 23:33:15 +0000
Message-ID: <400606.rc2053105992@nixpkgs.nixlore.dev>
In-Reply-To: <400606.patch.41ec0a61e6ee@nixpkgs.nixlore.dev>
References: <400606@nixpkgs.nixlore.dev> <400606.patch.41ec0a61e6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400606#discussion_r2053105992
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-cmake/package.nix b/pkgs/by-name/gz/gz-cmake/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "gz-cmake";
> +  version = "4.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "gazebosim";
> +    repo = "gz-cmake";
> +    tag = "gz-cmake${lib.versions.major finalAttrs.version}_${finalAttrs.version}";

DRY: Please move that logic into an intermediate variable, in a let/in close before calling stdenv.mkDerivation
