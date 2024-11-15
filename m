From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 15 Nov 2024 14:38:31 +0000
Message-ID: <287236.rc1843926345@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1605622180@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1605622180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1843926345
X-GitHub-Login: PatrickDaG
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

Should the `client.ui.enable` option then be removed as it doesn't do anything?
