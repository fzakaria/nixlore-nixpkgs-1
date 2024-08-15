From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot4-mono: init at 4.2.1
Date: Thu, 15 Aug 2024 12:53:21 +0000
Message-ID: <285941.rc1718361735@nixpkgs.nixlore.dev>
In-Reply-To: <285941.patch.c5a292736465@nixpkgs.nixlore.dev>
References: <285941@nixpkgs.nixlore.dev> <285941.patch.c5a292736465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285941#discussion_r1718361735
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/mono/default.nix b/pkgs/development/tools/godot/4/mono/default.nix
> @@ -0,0 +1,208 @@
> [...]
> +    echo "Building Assemblies"
> +    scons p=${withPlatform} target=${withTarget} precision=${withPrecision} module_mono_enabled=yes mono_glue=yes
> +
> +    echo "Building C#/.NET Assemblies"
> +    python modules/mono/build_scripts/build_assemblies.py --godot-output-dir bin --precision=${withPrecision}
> +    '';
> +
> +  installPhase = ''

runHooks are missing
