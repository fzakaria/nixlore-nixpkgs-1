From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Fri, 14 Mar 2025 16:34:39 +0000
Message-ID: <372979.rc1995893391@nixpkgs.nixlore.dev>
In-Reply-To: <372979.rc1995851729@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.rc1995851729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1995893391
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -633,14 +576,80 @@ in
> [...]
> +          path = [ cfg.package ];
> +          environment.LD_LIBRARY_PATH = nssModulesPath;
> +
> +          restartTriggers = [ config.environment.etc."ssh/sshd_config".source ];
> +
> +          serviceConfig = {
> +            Type = "notify";
> +            Restart = "always";

We could probably also set this to `on-failure`, but I just kept it from how it was before.
