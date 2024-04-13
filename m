From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] davinci-resolve: fix desktop item, fix mainProgram for studio variant
Date: Sat, 13 Apr 2024 23:24:39 +0000
Message-ID: <278164.rc1564314593@nixpkgs.nixlore.dev>
In-Reply-To: <278164.patch.5ff3569dc815@nixpkgs.nixlore.dev>
References: <278164@nixpkgs.nixlore.dev> <278164.patch.5ff3569dc815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278164#discussion_r1564314593
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -162,10 +162,10 @@ let
> [...]
>          (makeDesktopItem {
> -          name = "davinci-resolve";
> -          desktopName = "Davinci Resolve";
> +          name = "davinci-resolve${lib.optionalString studioVariant "-studio"}";
> +          desktopName = "Davinci Resolve${lib.optionalString studioVariant " Studio"}";
>            genericName = "Video Editor";
> -          exec = "resolve";
> +          exec = "davinci-resolve${lib.optionalString studioVariant "-studio"}";

could you also add this logic to `meta.mainProgram`?
