From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Sat, 16 Mar 2024 10:59:49 +0000
Message-ID: <296009.rc1527152744@nixpkgs.nixlore.dev>
In-Reply-To: <296009.rc1526770074@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev> <296009.rc1526770074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#discussion_r1527152744
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +    runHook postBuild
> +  '';
> +
> +  /*
> +    We use the created releases, and not the tags, for the update script as nix-update loads releases.atom
> +    that contains both. Sometimes upstream pushes the tags but the Github releases don't get created due to
> +    CI errors. Last time this happened was on 8-32, where a tag was created but no releases were created.

@NotAShelf would you prefer to adjust this in your PR and have it merged on its own or do we want to continue the proton-ge init here?
