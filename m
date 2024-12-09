From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngn-k: unstable-2022-11-28 -> unstable-2024-06-28
Date: Mon, 09 Dec 2024 18:58:54 +0000
Message-ID: <363315.rc1876520542@nixpkgs.nixlore.dev>
In-Reply-To: <363315.patch.ddddfdc0591d@nixpkgs.nixlore.dev>
References: <363315@nixpkgs.nixlore.dev> <363315.patch.ddddfdc0591d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363315#discussion_r1876520542
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
> @@ -3,44 +3,35 @@
>  , stdenvNoLibs
>  , fetchFromGitea
>  , runtimeShell
> -, doCheck ? withLibc && stdenv.hostPlatform == stdenv.buildPlatform
> -, withLibc ? true
> +, doCheck ? stdenv.hostPlatform == stdenv.buildPlatform

```suggestion
, doCheck ? stdenv.buildPlatform.canExecute stdenv.hostPlatform
```
This will help run checks when cross compiling on targets that can actually execute code from the platform they're building for (assuming that is the requirement of running checks for this projects, but correct me if I'm wrong)
