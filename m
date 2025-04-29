From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.kdenlive: add rnnoise-plugin
Date: Tue, 29 Apr 2025 12:56:34 +0000
Message-ID: <402815.rc2066285949@nixpkgs.nixlore.dev>
In-Reply-To: <402815.patch.a88a7e4b7c5f@nixpkgs.nixlore.dev>
References: <402815@nixpkgs.nixlore.dev> <402815.patch.a88a7e4b7c5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402815#discussion_r2066285949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdenlive/default.nix b/pkgs/kde/gear/kdenlive/default.nix
> @@ -47,8 +50,9 @@ mkKdeDerivation {
>      open-timeline-io
>    ];
>  
> -  qtWrapperArgs = [
> +  qtWrapperArgs = lib.optionals (enablePlugins) [

We don't need the () here
