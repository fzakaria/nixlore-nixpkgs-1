From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dive: add shell completion
Date: Thu, 05 Jun 2025 01:55:20 +0000
Message-ID: <414102.rc2127794054@nixpkgs.nixlore.dev>
In-Reply-To: <414102.patch.3555936f7712@nixpkgs.nixlore.dev>
References: <414102@nixpkgs.nixlore.dev> <414102.patch.3555936f7712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414102#discussion_r2127794054
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dive/package.nix b/pkgs/by-name/di/dive/package.nix
> @@ -35,6 +39,13 @@ buildGoModule rec {
>      "-X main.version=${version}"
>    ];
>  
> +  postInstall = ''

suggestion: Add a guard to prevent cross-build issues.

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```

https://github.com/NixOS/nixpkgs/blob/da5af46a09eeb2b1c8f4193d626727d5b7460601/doc/hooks/installShellFiles.section.md?plain=1#L90-L110
