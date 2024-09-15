From: "interdependence" <interdependence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] backrest: init at 1.5.0
Date: Sun, 15 Sep 2024 21:52:13 +0000
Message-ID: <342141.rc1760350885@nixpkgs.nixlore.dev>
In-Reply-To: <342141.rc1760331662@nixpkgs.nixlore.dev>
References: <342141@nixpkgs.nixlore.dev> <342141.rc1760331662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342141#discussion_r1760350885
X-GitHub-Login: interdependence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  preCheck = ''
> +    # Use restic from nixpkgs, otherwise download fails in sandbox
> +    export BACKREST_RESTIC_COMMAND="${restic}/bin/restic"
> +    export HOME=$(pwd)
> +  '';
> +
> +  meta = with lib; {

Okay I fixed that.
