From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dependency-track: init at 4.11.6
Date: Thu, 25 Jul 2024 19:00:37 +0000
Message-ID: <328669.rc1691990668@nixpkgs.nixlore.dev>
In-Reply-To: <328669.rc1690383367@nixpkgs.nixlore.dev>
References: <328669@nixpkgs.nixlore.dev> <328669.rc1690383367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328669#discussion_r1691990668
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +    makeCacheWritable = true;
> +
> +    # The prepack script runs the build script, which we'd rather do in the build phase.
> +    npmPackFlags = [ "--ignore-scripts" ];
> +  };
> +in
> +
> +maven.buildMavenPackage rec {

It's needed for the `src` reference in line 32.
