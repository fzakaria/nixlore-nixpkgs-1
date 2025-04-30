From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Crossfire: fix python breakage, update server and client, add jxclient and editor
Date: Wed, 30 Apr 2025 19:29:30 +0000
Message-ID: <400098.rc2069319343@nixpkgs.nixlore.dev>
In-Reply-To: <400098.patch.b622ce87a899@nixpkgs.nixlore.dev>
References: <400098@nixpkgs.nixlore.dev> <400098.patch.b622ce87a899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400098#discussion_r2069319343
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crossfire-jxclient/package.nix b/pkgs/by-name/cr/crossfire-jxclient/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  patchPhase = ''
> +    rm -rf sounds
> +    ln -s ${sounds} sounds
> +  '';
> +
> +  buildPhase = ''
> +    gradle :createJar
> +  '';

```suggestion
  buildPhase = ''
  	runHook preBuild
    gradle :createJar
    runHook postBuild
  '';
```

The default phase provides these and so should the overwritten phase. The same holds for all phases you overwrite.
