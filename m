From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-smash: init at 0.1.1
Date: Tue, 19 Nov 2024 09:58:01 +0000
Message-ID: <351949.rc1848025693@nixpkgs.nixlore.dev>
In-Reply-To: <351949.patch.63cc45e9eabd@nixpkgs.nixlore.dev>
References: <351949@nixpkgs.nixlore.dev> <351949.patch.63cc45e9eabd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351949#discussion_r1848025693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-smash/package.nix b/pkgs/by-name/gi/git-smash/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/git-smash" --prefix PATH : "${lib.makeBinPath [ fuzzyMatcherPackage ]}"

```suggestion
    wrapProgram "$out/bin/git-smash" --suffix PATH : "${lib.makeBinPath [ fzf ]}"
```
