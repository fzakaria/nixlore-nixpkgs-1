From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: init
Date: Fri, 06 Jun 2025 05:53:50 +0000
Message-ID: <414337.rc2131554664@nixpkgs.nixlore.dev>
In-Reply-To: <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
References: <414337@nixpkgs.nixlore.dev> <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414337#discussion_r2131554664
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -0,0 +1,74 @@
> [...]
> +            newtConfig = builtins.fromJSON (builtins.readFile cfg.configFile);
> +          in
> +          utils.escapeSystemdExecArgs ([
> +            (lib.getExe pkgs.newt-go)
> +            "--id"
> +            newtConfig.id
> +            "--secret"
> +            newtConfig.secret

When this option is evaluated, the secret will end up in the Nix store. `systemd` has a [built-in secrets management system](https://systemd.io/CREDENTIALS/), so you might want to put the secrets file in a `LoadCredential` and then `cat` them from the `$CREDENTIALS_DIRECTORY` variable.
