From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 15 May 2025 20:51:36 +0000
Message-ID: <374302.rc2091941914@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.037a93ae9060@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.037a93ae9060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2091941914
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/astal/modules/tray.nix b/pkgs/development/libraries/astal/modules/tray.nix
> @@ -1,10 +1,13 @@
> [...]
> +  vala-panel-appmenu,
>  }:
>  buildAstalModule {
>    name = "tray";
> -  buildInputs = [ json-glib ];
> +  buildInputs = [
> +    json-glib
> +    vala-panel-appmenu

Actually, looking at the upstream definition, this just needs `appmenu-glib-translator` so most of the package above is unncecessary.

https://github.com/Aylur/astal/blob/4820a3e37cc8eb81db6ed991528fb23472a8e4de/lib/tray/default.nix#L13-L30
