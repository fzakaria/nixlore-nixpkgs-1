From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] niimprint: init at 0.1.0
Date: Wed, 11 Jun 2025 22:01:38 +0000
Message-ID: <409562.rc2141183407@nixpkgs.nixlore.dev>
In-Reply-To: <409562.patch.cb71a6a1cbaa@nixpkgs.nixlore.dev>
References: <409562@nixpkgs.nixlore.dev> <409562.patch.cb71a6a1cbaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409562#discussion_r2141183407
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niimprint/package.nix b/pkgs/by-name/ni/niimprint/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  pyproject = true;
> +
> +  # Relax Pillow version constraint to work with newer versions
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'pillow = "^10.1.0"' 'pillow = ">=10.1.0"'
> +  '';

Can you try `pythonRelaxDeps = [ "pillow" ];`?
