From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alacritty-theme: Fix `updateScript`, update
Date: Sun, 28 Apr 2024 17:00:56 +0000
Message-ID: <307504.rc1582243363@nixpkgs.nixlore.dev>
In-Reply-To: <307504.patch.26540cc2ac43@nixpkgs.nixlore.dev>
References: <307504@nixpkgs.nixlore.dev> <307504.patch.26540cc2ac43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307504#discussion_r1582243363
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/alacritty-theme/default.nix b/pkgs/data/themes/alacritty-theme/default.nix
> @@ -26,9 +26,7 @@ stdenvNoCC.mkDerivation (self: {
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = nix-update-script {
> -    extraArgs = [ "--version=branch" ];
> -  };
> +  passthru.updateScript = unstableGitUpdater {};

```suggestion
  passthru.updateScript = unstableGitUpdater {
    hardcodeZeroVersion = true;
  };
```

Mind rebasing and setting this? Just merged  #280501 which adds this option, and should also fix the version scheme to use the `0-` prefix.
