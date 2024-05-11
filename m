From: "vringar" <vringar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Ghidra extensions
Date: Sat, 11 May 2024 09:48:09 +0000
Message-ID: <310343.rc1597411830@nixpkgs.nixlore.dev>
In-Reply-To: <310343.rc1597365005@nixpkgs.nixlore.dev>
References: <310343@nixpkgs.nixlore.dev> <310343.rc1597365005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310343#discussion_r1597411830
X-GitHub-Login: vringar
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

Ghidra uses the [Java .properties](https://en.wikipedia.org/wiki/.properties) format which appears to be heavily underspecified. I think it might be best modeled by using TOML without the table or array feature or just keeping it as its own weird thing..
