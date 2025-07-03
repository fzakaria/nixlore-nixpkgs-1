From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubectl-sniff:init at 1.6.2
Date: Thu, 03 Jul 2025 20:12:28 +0000
Message-ID: <331587.rc2183674948@nixpkgs.nixlore.dev>
In-Reply-To: <331587.patch.3f817ed40380@nixpkgs.nixlore.dev>
References: <331587@nixpkgs.nixlore.dev> <331587.patch.3f817ed40380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331587#discussion_r2183674948
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ksniff/default.nix b/pkgs/applications/networking/cluster/ksniff/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "ksniff";
> +  version = "1.6.2";
> +
> +  src = fetchurl {
> +    url = "https://github.com/eldadru/ksniff/releases/download/v${version}/ksniff.zip";
> +    hash = "sha256-xZtcnqhNbLdxCW8SRskZtxOJ+dQjToWPSSkgiVflYf0=";
> +  };

Is there a specific reason why this fetches pre-compiled releases instead of building from source?

Building from source is always preferred.
