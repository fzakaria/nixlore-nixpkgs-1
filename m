From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Wed, 03 Apr 2024 10:57:38 +0000
Message-ID: <279789.rc1549480229@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1549443566@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1549443566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1549480229
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
> @@ -167,13 +189,60 @@ in
> [...]
> +          before = [ "graphical.target" "multi-user.target" ];
> +          wantedBy = [ "graphical.target" "multi-user.target" ];
> +          enable = true;
> +          script = ''
> +            export PATH="${lib.makeBinPath (with pkgs; [ findutils coreutils ])}:$PATH"
> +
> +            edid_paths=(
> +              /run/current-system/firmware/edid

added `/` at the end of each entry
