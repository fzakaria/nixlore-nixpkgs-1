From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Sun, 19 May 2024 19:15:12 +0000
Message-ID: <287236.rc1606087656@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1605622180@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1605622180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1606087656
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,513 @@
> [...]
> +                    phases = [ "installPhase" ];
> +                    installPhase = concatStringsSep "\n" [
> +                      ''
> +                        mkdir -p "$out/bin"
> +                        makeWrapper ${lib.getExe cfg.package} "$out/bin/netbird-${name}" \
> +                          ${escapeShellArgs makeWrapperArgs}
> +                      ''
> +                      (optionalString cfg.ui.enable ''

yeah, you either build UI wrapper for all clients or none at all
