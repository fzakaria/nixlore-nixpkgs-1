From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Fri, 11 Jul 2025 07:41:10 +0000
Message-ID: <424105.rc2199929599@nixpkgs.nixlore.dev>
In-Reply-To: <424105.patch.dc25b1af1ac1@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev> <424105.patch.dc25b1af1ac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#discussion_r2199929599
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin/default.nix b/pkgs/development/compilers/temurin/default.nix
> @@ -0,0 +1,444 @@
> [...]
> +          openjdk23
> +        else if lib.versionAtLeast featureVersion "21" then
> +          openjdk21
> +        else
> +          openjdk17;
> +
> +      repoName = "jdk${featureVersion}u";
> +      tagName = "jdk-${version}+${build}";

```suggestion
      repo = "jdk${featureVersion}u";
      tag = "jdk-${version}+${build}";
```
