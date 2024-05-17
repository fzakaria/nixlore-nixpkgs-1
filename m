From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-symbols: unstable-2023-11-17 -> 4.0.0-unstable-2024-05-17
Date: Fri, 17 May 2024 06:47:20 +0000
Message-ID: <312296.rc1604427622@nixpkgs.nixlore.dev>
In-Reply-To: <312296.patch.33589b279ef1@nixpkgs.nixlore.dev>
References: <312296@nixpkgs.nixlore.dev> <312296.patch.33589b279ef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312296#discussion_r1604427622
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/material-symbols/default.nix b/pkgs/data/fonts/material-symbols/default.nix
> @@ -28,12 +29,17 @@ stdenvNoCC.mkDerivation {
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = unstableGitUpdater { };
> +
>    meta = with lib; {

Remove `with lib;` from here, and add `lib.` to expressions that need it in the subset.
