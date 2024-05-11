From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 06:07:24 +0000
Message-ID: <310343.rc1597365005@nixpkgs.nixlore.dev>
In-Reply-To: <310343.patch.a44a2981efcd@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.patch.a44a2981efcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1597365005
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/build-extension.nix b/pkgs/tools/security/ghidra/build-extension.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +        GHIDRA_HOME=$out/lib/ghidra/Ghidra/Extensions/${pname}
> +        mkdir -p $GHIDRA_HOME
> +        cp -r . $GHIDRA_HOME/ghidra_scripts
> +        cd $GHIDRA_HOME
> +
> +        touch Module.manifest
> +        cat <<'EOF' > extension.properties

This could probably be better implemented with `lib.generators.toINI` or similar, although i can't say for certain if INI is the format ghidra uses
