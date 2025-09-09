From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sillytavern: add it
Date: Tue, 09 Sep 2025 15:48:41 +0000
Message-ID: <418452.rc2334078411@nixpkgs.nixlore.dev>
In-Reply-To: <418452.patch.f0303c62efbe@nixpkgs.nixlore.dev>
References: <418452@nixpkgs.nixlore.dev> <418452.patch.f0303c62efbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418452#discussion_r2334078411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sillytavern.nix b/nixos/modules/services/web-apps/sillytavern.nix
> @@ -0,0 +1,173 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.sillytavern = {
> +      description = "Silly Tavern";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      # required by sillytavern's extension manager
> +      path = [ pkgs.git ];

Not sure if we should use programs.git.package here or not, probably not.
