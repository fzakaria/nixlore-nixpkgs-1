From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Sun, 16 Nov 2025 08:57:10 +0000
Message-ID: <422550.rc2531760671@nixpkgs.nixlore.dev>
In-Reply-To: <422550.rc2531753110@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.rc2531753110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2531760671
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix b/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix
> @@ -0,0 +1,586 @@
> [...]
> +      mkdir -p "$HOME/mktxp"
> +      ln -sf "${configFile}" "$HOME/mktxp/mktxp.conf"
> +    '';
> +    serviceConfig = {
> +      DynamicUser = true;
> +      RuntimeDirectory = "mktxp";
> +      ExecStart = "${getExe cfg.package} export ${escapeShellArgs cfg.extraFlags}";
> +    };

I just realized I had reviewed this before, and read your comments:

> Regarding bind mounts

> I tried a bunch of different variants of using BindPaths and BindReadOnlyPaths but it just wasn't working well, mktxp really wants a writeable target so it can create a _mktxp.conf even if it doesn't get used, I ultimately ended up with the same dynamic user setup but simplified it a bit + removed the configWriteable option since it mostly doesn't need to exist anymore

Could you test if the above works? It should leave the outer `/run/mktxp/mktxp/` writable, while keeping the `mktxp.conf` readonly (the same behaviour as before, with the symlink to the nix store)
