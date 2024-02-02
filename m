From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 11:00:25 +0000
Message-ID: <285660.rc1475900209@nixpkgs.nixlore.dev>
In-Reply-To: <285660.rc1475484602@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev> <285660.rc1475484602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475900209
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +        runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +        substituteInPlace $out/share/applications/xppentablet.desktop \
> +          --replace "/usr/lib/pentablet/PenTablet.sh" "PenTablet" \
> +          --replace "/usr/share/icons/hicolor/256x256/apps/xppentablet.png" "xppentablet"
> +  '';

I don't know how I just didn't pay any attention to how I wrote the phases, sorry
