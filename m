From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Thu, 20 Jun 2024 23:32:07 +0000
Message-ID: <318647.rc1648240706@nixpkgs.nixlore.dev>
In-Reply-To: <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.patch.8e951c23494a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1648240706
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -44,44 +38,59 @@ buildDotnetModule rec {
> [...]
> -    "--prefix PATH : ${lib.makeBinPath [desktop-file-utils]}"
> +    "--prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}"
>      "--set APPIMAGE $out/bin/${meta.mainProgram}" # Make associating with nxm links work on Linux
>    ];
> 
> +  propagatedBuildInputs = [ (_7zz.override { inherit enableUnfree; }) ];
> +
>    runtimeDeps = [

```suggestion
  runtimeDeps = [
    desktop-file-utils
```
