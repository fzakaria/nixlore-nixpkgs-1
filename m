From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pkgs/applications: Fix some unstableGitUpdater users
Date: Mon, 29 Apr 2024 23:23:17 +0000
Message-ID: <307745.rc1583894149@nixpkgs.nixlore.dev>
In-Reply-To: <307745.patch.9da8c931d7a7@nixpkgs.nixlore.dev>
References: <307745@nixpkgs.nixlore.dev> <307745.patch.9da8c931d7a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307745#discussion_r1583894149
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/retroarch-assets.nix b/pkgs/applications/emulators/retroarch/retroarch-assets.nix
> @@ -24,7 +24,10 @@ stdenvNoCC.mkDerivation {
>  
>    dontBuild = true;
>  
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru.updateScript = unstableGitUpdater {
> +    # Only has a "Latest" tag
> +    hardcodeZeroVersion = true;

```suggestion
    tagPrefix = "v";
```
