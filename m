From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk: add PATH wrapper
Date: Fri, 07 Mar 2025 18:11:41 +0000
Message-ID: <386768.rc1985486228@nixpkgs.nixlore.dev>
In-Reply-To: <386768.patch.6c34c2b80af6@nixpkgs.nixlore.dev>
References: <386768@nixpkgs.nixlore.dev> <386768.patch.6c34c2b80af6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386768#discussion_r1985486228
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
> @@ -110,6 +96,31 @@ rustPlatform.buildRustPackage rec {
>    doInstallCheck = true;
>    versionCheckProgramArg = "-V";
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/binwalk --prefix PATH : ${

```suggestion
    wrapProgram $out/bin/binwalk --suffix PATH : ${
```

This makes it easier to override these packages
