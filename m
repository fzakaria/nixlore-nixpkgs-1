From: "M0ustach3" <M0ustach3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/backrest: init
Date: Thu, 03 Jul 2025 17:42:51 +0000
Message-ID: <422093.rc2183382589@nixpkgs.nixlore.dev>
In-Reply-To: <422093.rc2183178482@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev> <422093.rc2183178482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093#discussion_r2183382589
X-GitHub-Login: M0ustach3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/backrest.nix b/nixos/modules/services/backup/backrest.nix
> @@ -0,0 +1,178 @@
> [...]
> +    };
> +
> +    systemd.services.backrest = {
> +      description = "Web-accessible backup solution built on top of restic.";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network-online.target" ];
> +      wants = [ "network-online.target" ];
> +      path = [ pkgs.bash ]; # Needed for the hooks to work

Thanks ! Do you think this should be noted upstream ? From the package directly ? I never used this `patchShebangs` .

By looking at upstream, I can see that it actually parses the shebang in the hook at the top of the script so you could work around the issue by specifying a shebang like `#!/run/current-system/sw/bin/bash` but i'm unsure if that's the best way to do it
