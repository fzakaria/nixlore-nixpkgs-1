From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capacities: init at 1.48.7
Date: Tue, 13 May 2025 23:48:40 +0000
Message-ID: <360002.rc2087779783@nixpkgs.nixlore.dev>
In-Reply-To: <360002.rc2085028521@nixpkgs.nixlore.dev>
References: <360002@nixpkgs.nixlore.dev> <360002.rc2085028521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360002#discussion_r2087779783
X-GitHub-Login: redyf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/capacities/package.nix b/pkgs/by-name/ca/capacities/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +appimageTools.wrapType2 rec {
> +  inherit name src;
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/${name} $out/bin/${pname}
> +    source "${makeWrapper}/nix-support/setup-hook"
> +    wrapProgram $out/bin/${pname} \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"

Updated :+1: 
Should I also change the other places where pname is being called aswell?
