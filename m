From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-smash: init at 0.1.1
Date: Wed, 06 Nov 2024 10:37:11 +0000
Message-ID: <351949.rc1830779708@nixpkgs.nixlore.dev>
In-Reply-To: <351949.patch.63cc45e9eabd@nixpkgs.nixlore.dev>
References: <351949@nixpkgs.nixlore.dev> <351949.patch.63cc45e9eabd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351949#discussion_r1830779708
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-smash/package.nix b/pkgs/by-name/gi/git-smash/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    makeWrapper
> +  ];
> +
> +  postFixup = ''
> +    wrapProgram "$out/bin/git-smash" --prefix PATH : "${fuzzyMatcherPackage}/bin"

```suggestion
    wrapProgram "$out/bin/git-smash" --prefix PATH : "${lib.makeBinPath [ fuzzyMatcherPackage ]}"
```
