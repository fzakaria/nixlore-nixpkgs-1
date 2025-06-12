From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: ignore pre-release updates
Date: Thu, 12 Jun 2025 21:14:32 +0000
Message-ID: <415987.rc2143669774@nixpkgs.nixlore.dev>
In-Reply-To: <415987.rc2143654881@nixpkgs.nixlore.dev>
References: <415987@nixpkgs.nixlore.dev> <415987.rc2143654881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415987#discussion_r2143669774
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix
> @@ -88,7 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
>        gst-plugins-bad
>      ]);
>  
> -  passthru.updateScript = gitUpdater { rev-prefix = "v."; };
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v.";
> +    ignoredVersions = "(alpha|beta|rc)";

Specifically it's used here: https://github.com/NixOS/nixpkgs/blob/95c6538340d274c7ddb6c9428e67a50d8a8780cf/pkgs/common-updater/generic-updater.nix#L61
