From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: init at v0.9
Date: Mon, 01 Jan 2024 15:06:21 +0000
Message-ID: <272013.rc1439043758@nixpkgs.nixlore.dev>
In-Reply-To: <272013.patch.06c75518399b@nixpkgs.nixlore.dev>
References: <272013@nixpkgs.nixlore.dev> <272013.patch.06c75518399b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272013#discussion_r1439043758
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tftui/package.nix b/pkgs/by-name/tf/tftui/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = with python3.pkgs; [
> +    setuptools
> +    wheel
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

Not sure if this should have `terraform` as propagated build input? When testing this, it failed as I didn't had terraform in path.
