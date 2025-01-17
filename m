From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Fri, 17 Jan 2025 08:19:44 +0000
Message-ID: <373042.rc1919726139@nixpkgs.nixlore.dev>
In-Reply-To: <373042.patch.a62ecf96eaf5@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.patch.a62ecf96eaf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1919726139
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/rustic.nix b/nixos/modules/services/backup/rustic.nix
> @@ -0,0 +1,445 @@
> [...]
> +      let
> +        systemctl = "${config.systemd.package}/bin/systemctl";
> +      in
> +      pkgs.writeScript "rustic-postgres-starter-${k}" ''
> +        #!${pkgs.bash}/bin/bash
> +        set -euo pipefail
> +
> +        ${systemctl} start --no-block rustic-postgres-globals-${k}.service

This is the first line in the ExecStart, isn't it? And also the reason for the `root` requirement, correct?
So I'm wondering why not
* give less permissions where possible
* use `Wants` for this use-case.
