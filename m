From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Wed, 07 Feb 2024 07:57:36 +0000
Message-ID: <279789.rc1481028821@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1480314279@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1480314279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1481028821
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/display.nix b/nixos/modules/services/hardware/display.nix
> @@ -0,0 +1,141 @@
> [...]
> +        parameter as `edid/<filename>`.
> +      '';
> +      example = lib.literalExpression ''
> +        [
> +          (pkgs.runCommand "edid-custom" {} '''
> +            mkdir -p "$out/lib/firmware/edid"
> +            base64 -d > "$out/lib/firmware/edid/custom1.bin" <<'EOF'
> +            <insert your base64 encoded EDID file here `base64 < /sys/class/drm/card0-.../edid`>

I've submitted a whole package doing just that: https://github.com/NixOS/nixpkgs/pull/195815
Would have to test and revive it.
