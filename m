From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atlauncher: build from a binary release to resolve #396123
Date: Fri, 27 Jun 2025 18:53:39 +0000
Message-ID: <420584.rc2172678479@nixpkgs.nixlore.dev>
In-Reply-To: <420584.patch.fbfc5c811587@nixpkgs.nixlore.dev>
References: <420584@nixpkgs.nixlore.dev> <420584.patch.fbfc5c811587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420584#discussion_r2172678479
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -1,13 +1,14 @@
> [...]
> +  makeDesktopItem,
>    makeWrapper,
>    stdenvNoCC,
>  
> -  gamemodeSupport ? stdenvNoCC.hostPlatform.isLinux,
> -  textToSpeechSupport ? stdenvNoCC.hostPlatform.isLinux,
> +  gamemodeSupport ? stdenvNoCC.isLinux,
> +  textToSpeechSupport ? stdenvNoCC.isLinux,

This change is not needed, and discouraged.
