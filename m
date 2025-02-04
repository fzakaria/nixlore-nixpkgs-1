From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] systemd: make systemd-ssh-generator work
Date: Tue, 04 Feb 2025 22:04:44 +0000
Message-ID: <372979.rc1941962129@nixpkgs.nixlore.dev>
In-Reply-To: <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
References: <372979@nixpkgs.nixlore.dev> <372979.patch.0ea1aedc4d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372979#discussion_r1941962129
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -633,14 +576,80 @@ in
> [...]
> -
> +        services.sshd-keygen = {
> +          description = "SSH Host Keys Generation";
> +          unitConfig = {
> +            ConditionFileNotEmpty = map (k: "|!${k.path}") cfg.hostKeys;
> +          };
> +          serviceConfig = {
> +            Type = "oneshot";

I think `RemainAfterExit` would make sense here to avoid retrigerring this unit at a later point.
