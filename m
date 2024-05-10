From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throttled: fix execution
Date: Fri, 10 May 2024 14:11:41 +0000
Message-ID: <309377.rc1596806583@nixpkgs.nixlore.dev>
In-Reply-To: <309377.patch.409122886c93@nixpkgs.nixlore.dev>
References: <309377@nixpkgs.nixlore.dev> <309377.patch.409122886c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309377#discussion_r1596806583
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/throttled/default.nix b/pkgs/tools/system/throttled/default.nix
> @@ -11,7 +11,11 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-0MsPp6y4r/uZB2SplKV+SAiJoxIs2jgOQmQoQQ2ZKwI=";
>    };
>  
> -  nativeBuildInputs = [ python3Packages.wrapPython ];
> +  nativeBuildInputs = [
> +    gobject-introspection
> +    python3Packages.wrapPython
> +    wrapGAppsHook3

If this is not a GTK app, `wrapGAppsNoGuiHook` should be sufficient.
