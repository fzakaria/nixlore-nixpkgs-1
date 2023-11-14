From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Tue, 14 Nov 2023 22:40:40 +0000
Message-ID: <266880.rc1393398637@nixpkgs.nixlore.dev>
In-Reply-To: <266880.rc1393370170@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.rc1393370170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r1393398637
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/docuseal.nix b/nixos/modules/services/web-apps/docuseal.nix
> @@ -0,0 +1,174 @@
> [...]
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStartPre = pkgs.writeShellScript "docuseal-pre-script" ''
> +          cat > /var/lib/docuseal/docuseal.env <<EOF
> +          SECRET_KEY_BASE="$(cat ${cfg.secretKeyBaseFile})"
> +          EOF
> +        '';
> +        ExecStart = "${cfg.package}/bin/rails server --pid=/var/lib/docuseal/docuseal.pids";

the `--pid` flag is for ruby. If this is not present, then ruby want to place it next to its application ( into `/nix/store/`)
