From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] temurin-{jdk, jre}: init
Date: Fri, 11 Jul 2025 07:41:33 +0000
Message-ID: <424105.rc2199930590@nixpkgs.nixlore.dev>
In-Reply-To: <424105.patch.dc25b1af1ac1@nixpkgs.nixlore.dev>
References: <424105@nixpkgs.nixlore.dev> <424105.patch.dc25b1af1ac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424105#discussion_r2199930590
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin/default.nix b/pkgs/development/compilers/temurin/default.nix
> @@ -0,0 +1,444 @@
> [...]
> +    stdenv.mkDerivation (finalAttrs: {
> +      pname = "temurin-jdk-${featureVersion}";
> +      version = "${version}+${build}";
> +
> +      src = fetchFromGitHub {
> +        owner = "adoptium";
> +        repo = repoName;
> +        rev = tagName;

```suggestion
        inherit repo tag;
```
