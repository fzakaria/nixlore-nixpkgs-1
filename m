From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanguards: init at 0.3.1
Date: Sun, 29 Dec 2024 22:17:23 +0000
Message-ID: <345996.rc1899200648@nixpkgs.nixlore.dev>
In-Reply-To: <345996.rc1785245368@nixpkgs.nixlore.dev>
References: <345996@nixpkgs.nixlore.dev> <345996.rc1785245368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345996#discussion_r1899200648
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vanguards/package.nix b/pkgs/by-name/va/vanguards/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  doCheck = false;
> +  src = pkgs.fetchFromGitHub {
> +    owner = "mikeperry-tor";
> +    repo = pname;
> +    rev = "c3961ac40ca0bce67f79bc76021f5817730033b8";
> +    sha256 = "sha256-y5WwDLn2asYcA5hTl++UVeH5KZ8VRP4sMIjRv9y7GVE=";
> +  };
> +  propagatedBuildInputs = with vgpkgs; [

You can override the versions used using overrideAttrs. However I would advise against adding new dependencies on Python 2 in nixpkgs.
