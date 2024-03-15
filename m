From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] proton-ge-bin: init at 9-1, nixos/steam: use steamcompattool output for extraCompatPackages
Date: Fri, 15 Mar 2024 19:49:53 +0000
Message-ID: <296009.rc1526770074@nixpkgs.nixlore.dev>
In-Reply-To: <296009.patch.74c55dbb2546@nixpkgs.nixlore.dev>
References: <296009@nixpkgs.nixlore.dev> <296009.patch.74c55dbb2546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296009#discussion_r1526770074
X-GitHub-Login: Shawn8901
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

```suggestion
    CI errors. Last time this happened was on 8-33, where a tag was created but no releases were created.
```

actually it was 8-33 https://github.com/GloriousEggroll/proton-ge-custom/releases/tag/GE-Proton8-33  which has no release https://github.com/GloriousEggroll/proton-ge-custom/releases 
i did state that out wrong on the first comment, but when noting it down here, we should be correct with the numbers i guess; i also edited that comment 3 days ago, when i double checked the numbers.
